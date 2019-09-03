From: "xiorcale" <xiorcale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive.combined.scheme-full doesn't build on nixos-unstable
Date: Tue, 03 Sep 2019 17:04:28 +0000
Message-ID: <68018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68018
X-GitHub-Login: xiorcale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
texlive.combined.scheme-full seems broken on *unstable* channel (configuration doesn't build).

**To Reproduce**
Steps to reproduce the behavior:
1. add: ```environment.systemPackages = [ texlive.combined.scheme-full ]```to the configuration.nix
2. launch ```nixos-rebuild switch --upgrade```
3. observe the build failing

**Expected behavior**
the configuration should build


**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.69, NixOS, 19.09pre191505.7d5375ebf4c (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre191505.7d5375ebf4c"`
 - channels(kjuvi): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68018
