From: "coot" <coot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error when search in `haskell.packages.ghc861`
Date: Tue, 09 Oct 2018 19:56:44 +0000
Message-ID: <48117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48117
X-GitHub-Login: coot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whenever searching with
```
nix-env -f "<nixpkgs>" -qa -A haskell.packages.ghc861
```
I got an error:
```
error: attribute 'hoopl_3_10_2_2' missing, at /nix/store/hw3da97pjqm29imfscl6q84qlb4nyb7p-nixp
kgs-18.09pre148461.bf1b50cbc8f/nixpkgs/pkgs/development/haskell-modules/configuration-ghc-8.6.
x.nix:45:11
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.65-gentoo-nvidia, Gentoo, noversion`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixpkgs-18.09pre148461.bf1b50cbc8f"`
 - channels(marcin): `"nixpkgs-19.03pre154755.77eec2044fc"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48117
