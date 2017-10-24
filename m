From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Anti-aliasing disabled in konsole when running as a wayland session
Date: Tue, 24 Oct 2017 07:19:16 +0000
Message-ID: <30752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30752
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Fonts are *really* ugly in konsole when running in a wayland session due to anti-aliasing being disabled despite having enabled it in systemsettings5.


### Steps to reproduce

1. Run ```startplasmacompositor```
2. Enable anti-aliasing
3. Run konsole
4. Cry out in pain

I'll add more details.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.13.9, NixOS, 18.03.git.e91a36be9cM (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-18.03pre114421.799435b7ca"`
 - channels(peter): `""`
 - nixpkgs: `/home/peter/src/active/nixpkgs_unstable`

Cc: @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30752
