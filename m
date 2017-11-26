From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: netdata: ipfs check not working
Date: Sun, 26 Nov 2017 01:29:32 +0000
Message-ID: <32059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32059
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I configured IPFS on my server. Netdata should be able to monitor it.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/system/netdata/default.nix

Maybe python is completely missing and maybe also other (optional) dependencies.

cc @lethalman

### Steps to reproduce

1. install netdata service
2. install ipfs service
3. see if IPFS is shown in netdata

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.52, NixOS, 17.09.2182.7f6f0c49f0 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-17.09.2182.7f6f0c49f0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32059
