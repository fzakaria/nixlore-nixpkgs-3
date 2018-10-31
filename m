From: "swflint" <swflint@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SBCL Does not include Info manual
Date: Wed, 31 Oct 2018 18:09:24 +0000
Message-ID: <49539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49539
X-GitHub-Login: swflint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

SBCL currently does not ship with the manual in 'info' format.

### Steps to reproduce

`nix-shell -p sbcl --run 'info sbcl'` shows the man page, not the manual in 'info' format.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.76, NixOS, 19.03pre155751.45a419ab5a2 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(swflint): `"nixpkgs-18.09pre140158.640b6359ae3"`
 - channels(root): `"nixos-19.03pre155751.45a419ab5a2, unstable-18.09pre143771.a8c71037e04, nix1709-17.09.3263.9e1d8b74706, nix1803-18.03"`
 - nixpkgs: `/home/swflint/.nix-defexpr/channels/nixpkgs

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49539
