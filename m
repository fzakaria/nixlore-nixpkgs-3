From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't build xdg-desktop-portal-kde on unstable
Date: Tue, 15 Jan 2019 21:02:19 +0000
Message-ID: <54002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54002
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I can't build my configuration (https://github.com/balsoft/nixos-config) on latest unstable because xdg-desktop-portal-kde fails to build (it seems to be failing on hydra as well as it's not pre-built).
This is the log: https://gist.github.com/balsoft/48ed3cf11825d21adce10aa7b05d1b70

### Steps to reproduce

`nix build nixpkgs.xdg-desktop-portal-kde`

## Technical details
### Builds on my laptop: 
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.13, NixOS, 19.03pre165037.eebd1a92637 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre165037.eebd1a92637"`
 - channels(balsoft): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
### Fails on my desktop (with updated channel): 
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.13, NixOS, 19.03pre165037.eebd1a92637 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(balsoft): `""`
 - channels(root): `"nixos-19.03pre166308.626233eee6e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54002
