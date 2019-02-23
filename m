From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wire-desktop: Only blank window shown
Date: Sat, 23 Feb 2019 00:16:56 +0000
Message-ID: <56224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56224
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

wire-desktop is non-functional, as after start only a blank window is displayed and nothing except quitting it works.
This happens no matter whether the package is run from a nix-shell ow whether it's installed into an environment.

### Steps to reproduce

`nix-shell -p wire-desktop --command "wire-desktop"`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.20, NixOS, 18.09.2137.168cbb39691 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2247.3276e04a39e, nixos-unstable-19.03pre170194.2a81eceeba6"`
 - channels(user): `"home-manager-18.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56224
