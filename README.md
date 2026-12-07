# Traffic_lights

An 8086 assembly program that drives a four-way traffic light, written for the emu8086 `Traffic_Lights` device.

## How it works

`code.asm` starts with `#start=Traffic_Lights.exe#`, which tells emu8086 to attach the traffic light device. Each light state is a 16-bit word written to port 4: the twelve signals take three bits each (red in the low bit, green in the high bit) and four bits are unused.

The program sets every light to red (`all_red`), then walks a table of situations:

```
situation  0000_0011_0000_1100b
s1         0000_0110_1001_1010b
s2         0000_1000_0110_0001b
s3         0000_1000_0110_0001b
s4         0000_0100_1101_0011b
```

Each situation is sent to the device, then the program waits five seconds with `int 15h` (`ax=8600h`, `cx:dx = 4C4B40h` microseconds) before moving two bytes down the table. At the end of the table it loops back to the first situation.

## Run it

Open `code.asm` in emu8086, assemble and run; the traffic light window comes from the `#start` directive.

## Also here

`flowchart.png` and `flowchart.eddx` are the flow chart of the state sequence, and `Presentation.pptx` and `Presentation Elma3rd.pptx` are the project presentations.

---

Elsayed Elmandoh - NLP/LLM Engineer - [elsayedelmandoh.github.io](https://elsayedelmandoh.github.io/)
