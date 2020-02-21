From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Alacritty won't start - found no glX extensions
Date: Fri, 21 Feb 2020 08:30:21 +0000
Message-ID: <80702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80702
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Since last update on `nixos-unstable`, I can't launch Alacritty. I get this error:

```
Alacritty encountered an unrecoverable error:
         Error creating GL context; Received multiple errors. Errors: `[OsError("Could not create EGL display object"), OsError("`glXQueryExtensionsString` found no glX extensions")]`
```
cc @filalex77  @Mic92 

**To Reproduce**
Steps to reproduce the behavior:
1. run `alacritty`

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.4, NixOS, 20.09.git.e2b4abe3c8f (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(karol): `""`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80702
