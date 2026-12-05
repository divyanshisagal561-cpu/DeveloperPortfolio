# System Profile

| Component | Specification |
|---|---|
| CPU Model | 11th Gen Intel(R) Core(TM) i5-1145G7 @ 2.60GHz |
| CPU Cores | 8 |
| Total RAM | 7.5Gi |
| Available RAM | 7.0Gi |
| Primary Storage | 722.9M (HDD) |
| Operating System | Ubuntu 26.04.1 LTS |
| Kernel Version | 6.18.58.1-microsoft-standard-WSL2 |

## Binary Number Representation

### Decimal 75 to Binary (repeated division by 2)

| Step | Division | Quotient | Remainder |
|---|---|---|---|
| 1 | 75 ÷ 2 | 37 | 1 |
| 2 | 37 ÷ 2 | 18 | 1 |
| 3 | 18 ÷ 2 | 9 | 0 |
| 4 | 9 ÷ 2 | 4 | 1 |
| 5 | 4 ÷ 2 | 2 | 0 |
| 6 | 2 ÷ 2 | 1 | 0 |
| 7 | 1 ÷ 2 | 0 | 1 |

Reading the remainders from bottom to top: **75 = 1001011 (binary)**

Check: 64 + 8 + 2 + 1 = 75

### Binary 110101 to Decimal (positional weight method)

| Bit | 1 | 1 | 0 | 1 | 0 | 1 |
|---|---|---|---|---|---|---|
| Weight | 2^5 = 32 | 2^4 = 16 | 2^3 = 8 | 2^2 = 4 | 2^1 = 2 | 2^0 = 1 |
| Value | 32 | 16 | 0 | 4 | 0 | 1 |

32 + 16 + 0 + 4 + 0 + 1 = **53**

### Why do computers use binary?
Computers use binary because electronic circuits can reliably represent only two states, ON (1) and OFF (0), which keeps hardware simple, fast, and resistant to noise.
