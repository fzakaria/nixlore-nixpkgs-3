From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-install` doesn't work within a `nix-shell`
Date: Sun, 05 Jun 2016 21:13:39 +0000
Message-ID: <16015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16015
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

running `nixos-install` while inside `nix-shell -p vim` eventually yields an error, as first observed here

http://lists.science.uu.nl/pipermail/nix-dev/2016-April/020189.html
### Steps to reproduce

install nixos. In particular, I reproduced this by following these instructions for setting up a Vultr vps https://www.vultr.com/docs/install-nixos-on-vultr

it reproduced with 14.12, 15.09, 16.03
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
- Nix version: (run `nix-env --version`)
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16015
