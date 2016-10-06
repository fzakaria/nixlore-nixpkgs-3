From: "FlorentBecker" <FlorentBecker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: scribus scripts cannot find Tkinter
Date: Thu, 06 Oct 2016 08:19:25 +0000
Message-ID: <19292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19292
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The python scripts included with scribus (at least the calendar wizard) fail with "cannot find Tkinter".
### Steps to reproduce

install scribus. run it and select Scripts > Calendar Wizard.
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...) 16.09pre85931.125ffff
- Nix version: (run `nix-env --version`) nix-env (Nix) 1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  "16.09pre85931.125ffff"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19292
