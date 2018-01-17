From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-install fails with error: path '/nix/store/gy4yv67gv3j6in0lalw37j353zdmfcwm-nix-1.11.16' is not valid
Date: Wed, 17 Jan 2018 21:44:11 +0000
Message-ID: <33990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33990
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`nixos-install` fails with `error: path '/nix/store/gy4yv67gv3j6in0lalw37j353zdmfcwm-nix-1.11.16' is not valid`

### Steps to reproduce

Follow the instructions there: https://nixos.wiki/wiki/Install_NixOS_on_Online.Net
to bootstrap nixos from Ubuntu 16.04.3 LTS (xenial) x86_64

Used to run without troubles. I suspect something changed with recent nix.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.4.0-97-generic, Ubuntu, 16.04.3 LTS (Xenial Xerus)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2754.66b4de79e38"`
 - channels(eeva): `"nixos-17.09.2754.66b4de79e38"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixos`

### Fail log

http://lpaste.net/2901932243096174592

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33990
