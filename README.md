# SectorZ

A C compiler in 733 bytes of Z80 assembly. Inspired by [SectorC](https://xorvoid.com/sectorc.html).

SectorZ reads "Barely C" source code over serial, compiles it to Z80 machine code, and executes the result. The entire compiler fits in 733 bytes.

## Supported Features

- Global variables (`int name ;`)
- Functions (`void name ( ) { ... }`)
- `if` / `while` control flow
- 14 binary operators: `+ - * & | ^ << >> == != < > <= >=`
- Pointer dereference (`*`) and address-of (`&`)
- Inline machine code (`asm ( byte ... ) ;`)
- Parenthesized subexpressions

All tokens must be separated by spaces.

## Building

Requires [z80asm](https://formulae.brew.sh/formula/z80asm):

```
make
```

## Running

Requires the [retro-z80-emulator](https://github.com/ajokela/retro-z80-emulator):

```
(cat examples/primes.bc; printf '\x1a') | retroshield sectorz.bin
```

Output:

```
2 3 5 7 11 13 17 19 23 29 31 37 41 43 47 53 59 61 67 71 73 79 83 89 97
```

## Memory Layout

| Address  | Purpose |
|----------|---------|
| `$0000`  | Compiler code (733 bytes) |
| `$D000`  | Function trampoline table |
| `$D100`  | Variable storage (128 x 2-byte slots) |
| `$D200`  | Tokenizer state |
| `$D300+` | Generated code output |

## Write-up

See the full blog post at [tinycomputers.io](https://tinycomputers.io/posts/sectorz-a-c-compiler-in-733-bytes-of-z80-assembly.html).

## License

BSD 3-Clause. See [LICENSE](LICENSE).
