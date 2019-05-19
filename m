From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grub efi fails on latest nixos-unstable
Date: Sun, 19 May 2019 19:16:57 +0000
Message-ID: <61718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61718
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After upgrading bootloader breaks with
```
error: symbol `grub_file_filters' not found
Entering rescue mode
```

### Steps to reproduce



## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.44, NixOS, 19.09.git.2439b30 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61718
