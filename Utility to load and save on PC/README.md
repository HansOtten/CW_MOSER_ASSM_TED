# PC command line tools to manipulate MAE/RAE files

To get text into and out of the ASSM/TED program on the 6502 computer to the PC world one can use several methods:

1. [Upload or capture text with a terminal emulator](#method-1-terminal-emulator)
2. [Dump or upload the text buffer as a binary memory dump](#method-2-binary-memory-dumps)

| Tool | Purpose |
| --- | --- |
| [`StripBlanksMoser`](#strip-blanks) | Strip blanks from captured ASSM/TED output |
| [`AddNumbersMoser`](#add-numbers) | Add line numbers to a source file |
| [`RAEtoTXT`](#rae-to-txt) | Convert a binary MAE/RAE memory dump to a text file |
| [`TXTtoRAE`](#txt-to-rae) | Convert a text file to a binary MAE/RAE memory dump |

## Method 1: terminal emulator

The first is using a terminal emulator and upload a text file or catch the output of the ASSM/TED program. That gives some problems, mostly related to missing line numbers, or too many blanks.

### Strip blanks

The output of ASSM/TED to the screen contains many blanks. When you want to upload the captured output, those blanks have to go.

```text
D:\myfiles\MAE\PC tools>StripblanksMoser.exe
V1.0 Strip blanks from captured ASSM/TED Moser source file
V1.0 Hans Otten, 2024
Syntax: StripBlanksMoser <sourcefile with blanks> <output source file to upload to ASSM/TED> [Y]
Y to overwrite outputfile without question asked
```

### Add numbers

When you have a MAE/RAE source file without numbers, you can add those with this utility, increment of 10.

```text
D:\myfiles\MAE\PC tools>AddNumbersMoser.exe
V1.0 Add numbers 0001-9999 to source file to make a ASSM/TED Moser source file
V1.0 Hans Otten, 2024
Add numbers 0001-9999 to ASSM/TED Moser source
AddnumersMoser <sourcefile without numbers> <output source file with numbers> [Y]
Y to overwrite outputfile without question asked
```

## Method 2: binary memory dumps

The other way is to dump or upload the text buffer as memory binary dumps.

### Text storage format

Text is stored as:

```text
<high byte line number in BCD><low byte line number in BCD><characters in ASCII> .. <last character in ASCII with bit 7 set>
```

For example, the text

```text
10 test
```

is stored as:

```text
00 10 20 74 65 73 F4
```

### RAE to TXT

Converts a binary MAE/RAE file to an ASCII text file without line numbers and normal line end.

```text
D:\myfiles\MAE\PC tools>RAEtoTXT.exe
V1.0 Convert a  ASSM/TED Moser RAE memory dump to text file
V1.0 Hans Otten, 2024
RAEtoTXT <sourcefile memorydump> <output text file  [Y]
Y to overwrite outputfile without question asked
```

### TXT to RAE

Converts a text file to binary RAE format, with line numbers.

```text
D:\myfiles\MAE\PC tools>TXTtoRAE.exe
V1.0 Convert a  text file to ASSM/TED Moser RAE memory dump
V1.0 Hans Otten, 2024
TXTtoRAE <textfile > <output memorydump file  [Y]
Y to overwrite outputfile without question asked
```

## How to dump or upload the MAE/RAE text buffer

### Save

1. Start ASSM/TED and add some lines:

   ```text
   KIM
   2000 4C G

   C 1979 BY C. MOSER


   4163-53FC  5400-5EFC  5F00
   4163  5400

   >10test
   >20 lege regel
   >set

   4163-53FC  5400-5EFC  5F00
   4176  5400
   ```

   The current end address (`4176` in the example above) is to be stored at `D3` (low), `D4` (high) when loading.

2. `BR` to the KIM monitor and save `4163` to `4176` to a file. Remember the end address, add that to the filename!

### Load

1. Start ASSM/TED and `BR` to the monitor.
2. Load the memory with text, place the end address in `D3` (low), `D4` (high).
3. Enter ASSM/TED via the warm start at `2003`.
