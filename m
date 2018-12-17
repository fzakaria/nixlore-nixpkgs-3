From: "memberbetty" <memberbetty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aws-google-auth: secretstorage-3.1.0 not supported for interpreter python2.7
Date: Mon, 17 Dec 2018 16:53:48 +0000
Message-ID: <52445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52445
X-GitHub-Login: memberbetty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
In a context where `pkgs` points to `master`, `pkgs.aws-google-auth` fails to build on my machine:

> secretstorage-3.1.0 not supported for interpreter python2.7

### Steps to reproduce
- Have a reference to master in your configuration.nix, 
- add `aws-google-auth` to environment.systemPackages
- `nixos-rebuild switch`

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.87, NixOS, 18.09.git.7e88992 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1571.7795a7ad5f0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52445
