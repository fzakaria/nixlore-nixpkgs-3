From: "anm" <anm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitk does not run
Date: Sat, 25 Apr 2020 12:45:51 +0000
Message-ID: <86003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86003
X-GitHub-Login: anm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

gitk does not run.

**To Reproduce**

nix-shell -p gitFull

$ gitk
Error in startup script: expected integer but got "Vera"
    (database entry for "-font" in widget ".___tk_set_palette.button")
    invoked from within
"$q .___tk_set_palette.$q"
    (procedure "tk_setPalette" line 82)
    invoked from within
"tk_setPalette background $c selectColor $selc"
    (procedure "setui" line 8)
    invoked from within
"setui $uicolor"
    (file "/nix/store/922lxf3iy0mznrll0lrvy9vrwjan0d50-git-2.23.1/bin/gitk" line 12410)

**Notify maintainers**

**Metadata**

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.116, NixOS, 19.09.2426.9237a09d8ed (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(user): `""`
 - channels(root): `"nixos-19.09.2426.9237a09d8ed, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86003
