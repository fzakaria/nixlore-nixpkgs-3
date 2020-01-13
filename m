From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Progress doesn't work on nixos
Date: Mon, 13 Jan 2020 09:55:42 +0000
Message-ID: <77609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77609
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`cv`has a program called `progress` which allows you to see the progress of a lot of standard programs (cp, mv, dd, tar, cat, rsync, grep, fgrep, egrep, cut, sort, md5sum, sha1sum, sha224sum, sha256sum, sha384sum, sha512sum, adb, gzip, gunzip, bzip2, bunzip
2, xz, unxz, lzma, unlzma, 7z, 7za, zcat, bzcat, lzcat, split, gpg).

This has worked fine in the past for me, but running progress on nixos always gives me no output even if I am moving files around

it doesn't work in nix-shell, nor does it work if its in systemPackages

**To Reproduce**
Steps to reproduce the behavior:
1. install `cv`
2. move/copy a large file
3. `progress`

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.93, NixOS, 19.09.1840.f7d050ed4e3 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-19.09.1840.f7d050ed4e3, nixos-unstable-20.03pre208413.e1eedf29e5d"`
 - channels(dandellion): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- cv
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77609
