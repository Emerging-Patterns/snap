// snaprun.start: the JS lane's twin of start.c. The arguments arrive NUL
// separated and go straight to spawn, so no shell parses them. The child is
// detached and its streams are dropped, so this process can exit while it runs
// and nothing it prints can be mistaken for an answer.
// The braces keep the function names to this file, so in a program that holds
// two versions of this package neither copy's takes the place of the other's.
{
function snaprun_start(cmd) {
  const cp = require("child_process");
  const args = cmd.split("\0");
  try {
    const child = cp.spawn(args[0], args.slice(1), { detached: true, stdio: "ignore" });
    child.unref();
    return String(child.pid ?? 0);
  } catch (e) {
    return "0";
  }
}

io_eff(CID(snaprun.start), snaprun_start);
}
