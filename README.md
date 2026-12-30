![snap](https://raw.githubusercontent.com/Emerging-Patterns/.github/main/assets/banners/snap.png)

# snap

Program runner for [Bend 2](https://github.com/bendlang/bend). Run commands with an argv list (no shell), capture exit status and output, or run jobs concurrently.

## Install

### Bend (without ez)

Import directly from the Bend hub (`bend` fetches it on first run):

<!-- x-release-please-start-version -->
```bend
import snap@1.7.0.0/main.bend as Snap
```
<!-- x-release-please-end -->

<!-- x-release-please-start-version -->
Or pin by content hash using <https://hub.bend-lang.com/name/snap@1.7.0.0>.
<!-- x-release-please-end -->

### With ez

Easily install with [`ez`](https://github.com/Emerging-Patterns/ez):

```bash
ez add Emerging-Patterns/snap
```

## Usage

<!-- x-release-please-start-version -->
```bend
import snap@1.7.0.0/main.bend as Snap

def main() -> IO(Unit):
  do IO<Unit>:
    +out : String <- Snap.run(["echo", "hello"])
    IO.print(Snap.code(out))
    IO.print(Snap.text(out))
```
<!-- x-release-please-end -->
