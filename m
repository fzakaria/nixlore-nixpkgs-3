From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nix-repl` is incompatible with nix 2.0
Date: Mon, 05 Mar 2018 09:53:50 +0000
Message-ID: <36331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36331
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When having `nix-repl` installed in the system, updating nixos unstable fails because the package does not build.

Maybe we should print a proper error message from the `nix-repl` package for this.

### Steps to reproduce

Have `nix-repl` in `configuration.nix` and switching to latest unstable channel.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.19, NixOS, 18.03pre127921.9b25b9347d9 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre130719.a66ce38acea"`
 - channels(m): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36331
