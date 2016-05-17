From: "boobiesinc" <boobiesinc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnulib: hash mismatch? using latest master nixpkgs
Date: Tue, 17 May 2016 13:58:49 +0000
Message-ID: <15520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15520
X-GitHub-Login: boobiesinc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

![hash_virtualbox_nixos2_17_05_2016_16_02_10](https://cloud.githubusercontent.com/assets/19384416/15323123/0d7b3f22-1c49-11e6-8ec8-2b646ff1ea6f.png)
### Steps to reproduce

During `nixos-install` from the `nixos-minimal-16.09pre83100.25e3c09-x86_64-linux.iso`
but using the latest master nixpkgs with set NIX_PATH (if necessary, see [this](https://github.com/NixOS/nixpkgs/issues/14562#issuecomment-219475505) for context)
## Technical details

these don't seem to be needed:
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
- Nix version: (run `nix-env --version`)
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15520
