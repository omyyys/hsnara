# hsnara

hsnara is a Haskell compiler and interpreter for Nara, a small, statically typed, stack-based language targeting Linux x86-64.

hsnara bootstrapped [Nara's self-hosted compiler](https://github.com/omyyys/nara). The Haskell implementation lacks many features added after self-hosting.

To build and run Hello World, install GNU Make, GHC, NASM, and GNU binutils (`ld`).

```sh
make
./hsnara --run tests/native/hello_world.nara
```
