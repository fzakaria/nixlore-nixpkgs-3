From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ranger help functions are limited
Date: Wed, 15 Nov 2017 09:54:56 +0000
Message-ID: <31692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31692
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When you press `F1` in ranger, you get a choice of help functions.
Only `man` works as expected, the others just close the menu and go back to regular ranger.
The cli output says:
```
Failed to run: ['less -R', '/tmp/tmp6mvWv6']
[Errno 2] No such file or directory
```
Trying to run `ranger --debug` in order to get more debug output, results in no debug output at all.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.0, NixOS, 18.03pre120398.aeff3080d0 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-18.03pre120398.aeff3080d0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31692
