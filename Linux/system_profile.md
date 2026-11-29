
# System Profile

**Name:** Yashu Yadav  
**Roll Number:** 2601660041  
**Operating System:** Kali GNU/Linux Rolling

## Workstation Specifications

| Component | Specification |
|---|---|
| CPU Model Name | AMD A6-9220 RADEON R4, 5 COMPUTE CORES 2C+3G |
| Number of Cores | 2 Physical Cores, 2 Logical CPUs |
| Total RAM | 5.5 GiB |
| Available RAM | 5.1 GiB |
| Primary Storage | 1 TB Virtual Disk (SSD/HDD type not exposed by WSL2) |
| Operating System | Kali GNU/Linux Rolling 2026.3 |
| Kernel Version | 6.18.58.1-microsoft-standard-WSL2 |

## Commands Used

- `lscpu` - CPU information
- `free -h` - Memory information
- `lsblk` - Block device information
- `uname -a` - Kernel information
- `cat /etc/os-release` - Operating system information


## Binary Number Representation

### 1. Decimal to Binary Conversion (75)

To convert decimal 75 into binary, repeatedly divide the number by 2 and record the remainder.

| Division | Quotient | Remainder |
|---|---:|---:|
| 75 ÷ 2 | 37 | 1 |
| 37 ÷ 2 | 18 | 1 |
| 18 ÷ 2 | 9 | 0 |
| 9 ÷ 2 | 4 | 1 |
| 4 ÷ 2 | 2 | 0 |
| 2 ÷ 2 | 1 | 0 |
| 1 ÷ 2 | 0 | 1 |

Reading the remainders from bottom to top:

**75 (Decimal) = 1001011 (Binary)**

### 2. Binary to Decimal Conversion (110101)

Using the positional weight method, multiply each binary digit by its corresponding power of 2, starting from 2⁰ on the right.

| Binary Digit | Positional Weight | Calculation | Result |
|---|---:|---:|---:|
| 1 | 2⁵ | 1 × 32 | 32 |
| 1 | 2⁴ | 1 × 16 | 16 |
| 0 | 2³ | 0 × 8 | 0 |
| 1 | 2² | 1 × 4 | 4 |
| 0 | 2¹ | 0 × 2 | 0 |
| 1 | 2⁰ | 1 × 1 | 1 |

Adding all the results:

32 + 16 + 0 + 4 + 0 + 1 = **53**

**110101 (Binary) = 53 (Decimal)**

### 3. Why Computers Use Binary

Computers use binary internally because electronic circuits can reliably represent two distinct states, ON (1) and OFF (0), making binary a simple and reliable way to process and store information.

