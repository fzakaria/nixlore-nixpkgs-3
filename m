From: "Soft" <Soft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bpython desktop-file references /usr/bin/bpython
Date: Mon, 04 Mar 2019 17:41:33 +0000
Message-ID: <56831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56831
X-GitHub-Login: Soft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

bpython package contains a desktop file `bpython.desktop` which specifies bpython to be installed as `/usr/bin/bpython`. This breaks launching bpython through applications menu.

### Steps to reproduce

1. Install bpython package
2. Try to launch bpython using the included desktop-file

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.25, NixOS, 18.09.2266.aabc61049c0 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2266.aabc61049c0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56831
