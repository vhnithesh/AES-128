<div align="center">

# 🔐 AES-128 Hardware Implementation

### A fully pipelined AES-128 encryption engine implemented in Verilog HDL

[![Language](https://img.shields.io/badge/Language-Verilog%20HDL-blue?style=for-the-badge&logo=v&logoColor=white)](https://en.wikipedia.org/wiki/Verilog)
[![Standard](https://img.shields.io/badge/Standard-AES--128%20(FIPS%20197)-green?style=for-the-badge)](https://csrc.nist.gov/publications/detail/fips/197/final)
[![Architecture](https://img.shields.io/badge/Architecture-RTL%20Design-orange?style=for-the-badge)](https://en.wikipedia.org/wiki/Register-transfer_level)
[![License](https://img.shields.io/badge/License-MIT-purple?style=for-the-badge)](LICENSE)

</div>

---

## 📖 Overview

This project is a **Register Transfer Level (RTL)** implementation of the **Advanced Encryption Standard (AES-128)** — the symmetric-key block cipher standardized by NIST in FIPS 197. The design is built entirely in **Verilog HDL**, making it suitable for synthesis on FPGAs or ASICs.

The implementation encrypts a **128-bit plaintext** block using a **128-bit key**, executing all **10 rounds** of the AES algorithm as a combinational hardware pipeline.

> 💡 **AES-128** is one of the most widely used encryption standards in the world, securing everything from HTTPS traffic to disk encryption.

---

## ✨ Features

- ✅ Full **10-round AES-128** encryption pipeline
- ✅ Modular, hierarchical Verilog design
- ✅ **S-Box** implemented as a look-up table (256-entry case statement)
- ✅ Galois Field arithmetic — **GF(2⁸) mul×2** and **mul×3** operations
- ✅ **Key Expansion** generating all 11 round keys from a 128-bit seed key
- ✅ **SubBytes**, **ShiftRows**, **MixColumns**, **AddRoundKey** transformations
- ✅ Testbench included (`aes_tb.v`) for simulation & verification
- ✅ RTL schematic included

---

## 📁 Repository Structure

```
AES-128/
│
├── aes.v               # 🔑 Top-level: all modules in a single file
├── encryption.v        # Top-level encryption module (10-round pipeline)
├── key_expansion.v     # Key schedule — generates 11 round keys
├── round.v             # Standard AES round (SubBytes→ShiftRows→MixCols→AddRoundKey)
├── last_round.v        # Final round (SubBytes→ShiftRows→AddRoundKey, no MixCols)
├── sub_bytes.v         # SubBytes transformation (16× S-Box)
├── sbox.v              # AES S-Box (256-entry LUT)
├── shift_rows.v        # ShiftRows transformation
├── mix_column.v        # MixColumns transformation (4× mul_32)
├── mul_32.v            # 32-bit column mixer using GF(2⁸) arithmetic
├── mul_2.v             # GF(2⁸) multiply by 2
├── mul_3.v             # GF(2⁸) multiply by 3 (= mul2 XOR input)
├── round_constant.v    # AES round constants (Rcon) for key schedule
├── aes_tb.v            # 🧪 Testbench for simulation
└── rtl/                # RTL schematic / synthesis artifacts
```

---

## 🏗️ Architecture

### AES-128 Encryption Pipeline

```
Plaintext (128-bit)
       │
       ▼
┌──────────────┐
│  AddRoundKey │ ◄── Key Schedule (Round 0)
└──────────────┘
       │
       ▼
┌──────────────────────────────────────────┐
│           Rounds 1–9 (×9)                │
│  ┌──────────┐  ┌──────────┐              │
│  │ SubBytes │→ │ShiftRows │→             │
│  └──────────┘  └──────────┘              │
│  ┌───────────┐  ┌────────────┐           │
│  │MixColumns │→ │AddRoundKey │           │
│  └───────────┘  └────────────┘           │
└──────────────────────────────────────────┘
       │
       ▼
┌──────────────────────────────────────────┐
│           Final Round (Round 10)         │
│  ┌──────────┐  ┌──────────┐              │
│  │ SubBytes │→ │ShiftRows │→             │
│  └──────────┘  └──────────┘              │
│              ┌────────────┐              │
│              │AddRoundKey │              │
│              └────────────┘              │
└──────────────────────────────────────────┘
       │
       ▼
Ciphertext (128-bit)
```

### Key Expansion

The `key_expansion` module generates **11 round keys** (K₀–K₁₀) from the original 128-bit input key using:

- **SubWord** — applies S-Box to each byte of a word
- **RotWord** — cyclic left rotation of a 32-bit word
- **Rcon** — XOR with round constant from `round_constant.v`

---

## 🔧 Module Descriptions

| Module | File | Description |
|---|---|---|
| `encryption` | `encryption.v` | Top-level: wires AddRoundKey + 9 standard rounds + 1 final round |
| `key_expansion` | `key_expansion.v` | Generates all 11 round keys from seed key |
| `round` | `round.v` | One standard AES round (SubBytes → ShiftRows → MixColumns → AddRoundKey) |
| `last_round` | `last_round.v` | Final AES round (no MixColumns) |
| `sub_bytes` | `sub_bytes.v` | 16 parallel S-Box substitutions on 128-bit state |
| `sbox` | `sbox.v` | AES S-Box LUT (8-bit in → 8-bit out, 256 entries) |
| `shift_rows` | `shift_rows.v` | Cyclic byte shift per row of the 4×4 state matrix |
| `mix_column` | `mix_column.v` | MixColumns over 4 columns using GF(2⁸) multiplication |
| `mul_32` | `mul_32.v` | Applies AES MixColumn matrix to a 32-bit column |
| `mul_2` | `mul_2.v` | GF(2⁸) ×2: left shift + conditional XOR 0x1B |
| `mul_3` | `mul_3.v` | GF(2⁸) ×3: mul_2 result XOR original input |
| `round_constant` | `round_constant.v` | Outputs Rcon[1..10] = `{0x01, 0x02, 0x04, ..., 0x36}` |

---

## 🚀 Getting Started

### Prerequisites

You need a Verilog simulator. Popular options:

- [**Icarus Verilog**](http://iverilog.icarus.com/) (free, open-source)
- [**ModelSim / Questa**](https://www.intel.com/content/www/us/en/software/programmable/quartus-prime/model-sim.html)
- [**Vivado Simulator**](https://www.xilinx.com/products/design-tools/vivado.html) (for Xilinx FPGAs)

### Simulation with Icarus Verilog

```bash
# Clone the repository
git clone https://github.com/vhnithesh/AES-128.git
cd AES-128

# Compile all sources + testbench
iverilog -o aes_sim aes_tb.v aes.v

# Run simulation
vvp aes_sim

# (Optional) View waveforms
gtkwave dump.vcd
```

### Simulation with ModelSim

```tcl
# In ModelSim console
vlib work
vlog aes.v aes_tb.v
vsim -t 1ns work.aes_tb
run -all
```

---

## 🧪 Testbench

The testbench `aes_tb.v` instantiates the `encryption` module and applies test vectors to verify correctness.

**How to add your own test vectors:**

```verilog
// In aes_tb.v
initial begin
    i_Key        = 128'h000102030405060708090a0b0c0d0e0f;
    i_Plain_Text = 128'h00112233445566778899aabbccddeeff;

    #20;  // Wait for output

    // Expected ciphertext (NIST FIPS 197, Appendix B):
    // 69c4e0d86a7b04330d8cd26dfc8f7a0
    $display("Ciphertext: %h", o_Cipher_Text);
end
```

> ⚠️ You can validate output against the official [NIST AES test vectors](https://csrc.nist.gov/projects/cryptographic-algorithm-validation-program/block-ciphers).

---

## 🎓 How AES-128 Works

AES operates on a **4×4 matrix of bytes** (the *state*) and applies four transformations each round:

| Transformation | Purpose |
|---|---|
| **SubBytes** | Non-linear byte substitution via S-Box (provides confusion) |
| **ShiftRows** | Cyclic shift of each row (provides diffusion across columns) |
| **MixColumns** | Linear mixing of columns using GF(2⁸) math (provides diffusion) |
| **AddRoundKey** | XOR state with the round key (introduces key material) |

The **final round** omits MixColumns to make decryption symmetric.

**Key Schedule** derives 11 sub-keys from the original 128-bit key — one for the initial AddRoundKey and one for each of the 10 rounds.

---

## 🔮 Future Improvements

- [ ] Add **AES decryption** (InvSubBytes, InvShiftRows, InvMixColumns)
- [ ] Add **AES-192 and AES-256** key length support
- [ ] Implement **pipeline registers** for higher clock frequency
- [ ] Add **CBC / CTR / GCM mode** wrappers
- [ ] Write a Python golden model for automated test vector generation
- [ ] Add **GitHub Actions CI** for automated simulation on every push

---

## 📚 References

- [FIPS 197 — AES Standard (NIST)](https://csrc.nist.gov/publications/detail/fips/197/final)
- [The Design of Rijndael — Daemen & Rijmen](https://link.springer.com/book/10.1007/978-3-662-60769-5)
- [AES on Wikipedia](https://en.wikipedia.org/wiki/Advanced_Encryption_Standard)

---

## 👤 Author

**Nithesh VH**  
📧 [GitHub Profile](https://github.com/vhnithesh)

---

<div align="center">

⭐ **If you found this project helpful, please give it a star!** ⭐

</div>
