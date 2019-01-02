From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iso: error nixos-install
Date: Wed, 02 Jan 2019 10:09:05 +0000
Message-ID: <53188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53188
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Error install nixos form iso rev NixOS 19.03pre164737.a4e098519b3

### Steps to reproduce
run command
`nixos-install --root /mnt`

## Technical details
error: opening file '/nix/store/203d2c87van4rvc855rjjshkjvfpdy1s-nixos-19.03pre164737.a4e098519b3/default.nix': No such file or directory
 - system: `0`
 - host os: `Linux 4.20.0, NixOS, 19.03pre164737.a4e098519b3 (Koi)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre164737.a4e098519b3"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53188
