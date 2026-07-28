# Big Bang - DOS Compilation

The DOS version is compiled with `LOVE.BAT`.

This is a single-line batch file acting as the build script.

It runs the `wcl386` (Watcom C/C++ compiler) to compile `bunny.c` into  `BIGBANG.EXE`.
                                                  
```
wcl386 /3r /3s /oilr /s /bt=dos /l=dos4g /fe=BIGBANG bunny.c
```

## Argument Breakdown

| Argument      | Purpose                                |
|---------------|----------------------------------------|
| `/3r /3s`     | 386 register allocator, stack checking |
| `/oilr`       | Use the inline optimizer               |
| `/bt=dos`     | Seets DOS as the Target target OS      |
| `/l=dos4g`    | use DOS4G/W protect mode extender      |
| `/fe=BIGBANG` | Output executable name                 |
                                                                                                                                                                                                                                                   

