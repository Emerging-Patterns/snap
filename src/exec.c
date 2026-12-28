// snaprun.exec: runs a program with its arguments and answers the exit status on
// its own first line, then everything the program printed.
//
// The arguments arrive in one string, NUL separated (`wire` in src/argv.bend), and
// are handed to execvp as a vector. No shell sees them. The child gets /dev/null for stdin
// and one pipe for stdout and stderr, so it cannot touch this program's own
// stdio.
#include <fcntl.h>
#include <sys/wait.h>
#include <unistd.h>

// A program that holds two versions of this package has both copies of this
// file in its one C file. The effect's name holds the package's hash, so
// names made from it are this copy's own.
#define SNAPRUN_EXEC_OWN(eff, part) eff##_##part
#define snaprun_exec_run SNAPRUN_EXEC_OWN(CID(snaprun.exec), run)
#define snaprun_exec_use SNAPRUN_EXEC_OWN(CID(snaprun.exec), use)

Term snaprun_exec_run(Env e, Term* f, IoWork* w) {
  uint64_t n = 0;
  char* cmd = io_cstr(e, f[0], &n);

  // the NULs between arguments are already terminators, so each argument is
  // its own C string; count them
  size_t argc = 1;
  for (size_t i = 0; i < (size_t)n; i++) {
    if (cmd[i] == '\0') {
      argc++;
    }
  }
  char** argv = malloc((argc + 1) * sizeof(char*));
  size_t at = 0;
  argv[at++] = cmd;
  // an argument starts after every NUL, the last one included: an empty last
  // argument is the empty string at the end, which io_cstr terminates
  for (size_t i = 0; i < (size_t)n; i++) {
    if (cmd[i] == '\0') {
      argv[at++] = cmd + i + 1;
    }
  }
  argv[at] = NULL;

  size_t len = 0;
  size_t cap = 4096;
  char* buf = malloc(cap);
  int code = 127;
  int fds[2];
  if (pipe(fds) == 0) {
    pid_t pid = fork();
    if (pid == 0) {
      int nul = open("/dev/null", O_RDONLY);
      dup2(nul, 0);
      dup2(fds[1], 1);
      dup2(fds[1], 2);
      close(fds[0]);
      close(fds[1]);
      execvp(argv[0], argv);
      _exit(127);
    }
    close(fds[1]);
    ssize_t got;
    while ((got = read(fds[0], buf + len, cap - len)) > 0) {
      len += (size_t)got;
      if (len == cap) {
        cap *= 2;
        buf = realloc(buf, cap);
      }
    }
    close(fds[0]);
    if (pid > 0) {
      int status = 0;
      waitpid(pid, &status, 0);
      code = WIFEXITED(status) ? WEXITSTATUS(status) : 128 + WTERMSIG(status);
    }
  }

  char head[16];
  int hn = snprintf(head, sizeof(head), "%d\n", code);
  char* out = malloc((size_t)hn + len);
  memcpy(out, head, (size_t)hn);
  memcpy(out + (size_t)hn, buf, len);

  free(buf);
  free(argv);
  free(cmd);
  Term s = io_str(e, out, (size_t)hn + len);
  free(out);
  return s;
}

static void __attribute__((constructor)) snaprun_exec_use(void) {
  io_eff(CID(snaprun.exec), snaprun_exec_run);
}

#undef snaprun_exec_use
#undef snaprun_exec_run
#undef SNAPRUN_EXEC_OWN
