From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: antiword cant open files
Date: Thu, 15 Sep 2016 13:57:26 +0000
Message-ID: <18627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18627
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I can't open your mapping file (UTF-8.txt)
It is not in '/home/mog/.antiword' nor in '/usr/share/antiword'.

it is in my nix store /nix/store/ipvcr49qf4d3c1wzllfaqww7xsvfgrnd-antiword-0.37/share/antiword/UTF-8.txt so probably just needs a patch will do that eventually.
### Steps to reproduce

antiword something.doc
## Technical details

$ nixos-version
16.09.git.ebe7f35 (Flounder)
$ nix-env --version
nix-env (Nix) 1.11.4
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.09beta133.ebe7f35"
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
- Nix version: (run `nix-env --version`)
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18627
