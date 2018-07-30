From: "nek0" <nek0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python36Packages.rlp fails to build
Date: Mon, 30 Jul 2018 09:36:50 +0000
Message-ID: <44224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44224
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Above mentioned package fails to build wiith following error:
```
Processing ./rlp-1.0.1-py2.py3-none-any.whl
Collecting eth-utils<2,>=1.0.2 (from rlp==1.0.1)
  Could not find a version that satisfies the requirement eth-utils<2,>=1.0.2 (from rlp==1.0.1) (from versions: )
No matching distribution found for eth-utils<2,>=1.0.2 (from rlp==1.0.1)
builder for '/nix/store/259lk8n561lxni9j6vpiwpcxlhiifdv9-python3.6-rlp-1.0.1.drv' failed with exit code 1
```
### Steps to reproduce

run `nix-env -iA nixos.python36Packages.trezor`

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.56, NixOS, 18.09pre146471.d7d31fea7e7 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.09pre145679.dae9cf6106d, nixpkgs-18.09pre147646.408bd2b80ed"`
 - channels(nek0): `""`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44224
