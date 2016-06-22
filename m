From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Docker service is absent from nixpkgs?
Date: Wed, 22 Jun 2016 16:38:15 +0000
Message-ID: <16427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16427
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

There doesn't appear to be a docker unit (.service file) installed in NixOS.
### Steps to reproduce
```
 sudo systemctl list-units
```
Observer the lack of 'docker'
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

  16.03.948.a96c308 (Emu)
- Nix version: (run `nix-env --version`)

  nix-env (Nix) 1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

  "16.03.948.a96c308"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16427
