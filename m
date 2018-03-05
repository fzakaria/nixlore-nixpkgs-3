From: "lbodor" <lbodor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot install pythonPackages.credstash from nixos-unstable
Date: Mon, 05 Mar 2018 21:18:51 +0000
Message-ID: <36355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36355
X-GitHub-Login: lbodor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Error: Could not find a version that satisfies the requirement cryptography<2.1,>=1.5 (from credstash==1.14.0)

### Steps to reproduce

`nix-env -iA nixos.pythonPackages.credstash`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.81, NixOS, 18.03pre127921.9b25b9347d9 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre130719.a66ce38acea"`
 - channels(lbodor): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36355
