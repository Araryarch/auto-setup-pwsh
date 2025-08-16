# PowerShell Dev Environment Setup

Script ini akan otomatis:
- Mengecek & menginstall dependensi yang dibutuhkan (via `winget` / `npm`):
  - [zoxide](https://github.com/ajeetdsouza/zoxide)
  - [oh-my-posh](https://ohmyposh.dev/)
  - [Git](https://git-scm.com/)
  - [Node.js LTS](https://nodejs.org/)
  - [pnpm](https://pnpm.io/)
  - [bun](https://bun.sh/)
  - [MSYS2](https://www.msys2.org/) (untuk `g++`)
- Membuat / overwrite file **PowerShell Profile** (`$PROFILE`)  
- Menambahkan fungsi & alias custom (C/C++ compile & run, npm/pnpm/bun shortcut, dll)
- Reload profile supaya langsung aktif

---

## Cara Pakai

1. **Clone / download repo** ini atau copy file `setup-env.bat`.
2. Jalankan sebagai administrator:
   ```bat
   setup-env.bat
