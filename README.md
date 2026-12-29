# hssbpl

hssbpl is a Haskell compiler and interpreter for SBPL, a small, statically typed, stack-based language targeting Linux x86-64.

hssbpl used to bootstrap [**sbplsbpl**, the self-hosted SBPL compiler](https://github.com/omyyys/sbplsbpl). It is missing a lot of features that were implemented after self-hosting.

To build and run Hello World, install GNU Make, GHC with the `split` package, NASM, and GNU binutils (`ld`).

```sh
make
./hssbpl --run tests/native/hello_world.sbpl
```
