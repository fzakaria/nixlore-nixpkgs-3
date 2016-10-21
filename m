From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CPU frequency is always pushed at max on NixOS
Date: Fri, 21 Oct 2016 18:56:19 +0000
Message-ID: <19757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19757
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On a laptop with Intel Skylake 6300HQ CPU frequency is always seen pushed to max on NixOS, no matter which kernel version I use or whether I'm on battery or not; while frequency is seen lowered fine on Ubuntu. Am I missing something?
### Steps to reproduce

lscpu | grep MHz
powertop
both NixOS installer and installed system are affected
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
- Nix version: (run `nix-env --version`)
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19757
