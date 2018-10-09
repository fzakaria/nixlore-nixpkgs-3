From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpgme: 1.11.1 -> 1.12.0
Date: Tue, 09 Oct 2018 22:55:14 +0000
Message-ID: <48129.c428380763@nixpkgs.nixlore.dev>
In-Reply-To: <48129@nixpkgs.nixlore.dev>
References: <48129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48129#issuecomment-428380763
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48129&attempt_id=69c01f7c-ed36-484c-98a0-10e192e3c06e)

Attempted: gpgme

Partial log (click to expand)
```
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mhzllkzwsnyw9nfn43v7jyks8ck0s0yc-gpgme-1.12.0-dev/lib  /nix/store/mhzllkzwsnyw9nfn43v7jyks8ck0s0yc-gpgme-1.12.0-dev/bin
patching script interpreter paths in /nix/store/mhzllkzwsnyw9nfn43v7jyks8ck0s0yc-gpgme-1.12.0-dev
/nix/store/mhzllkzwsnyw9nfn43v7jyks8ck0s0yc-gpgme-1.12.0-dev/bin/gpgme-config: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/mhzllkzwsnyw9nfn43v7jyks8ck0s0yc-gpgme-1.12.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/r8lk5vdym9nv3lf0fygnsl865b752hgw-gpgme-1.12.0-info
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/r8lk5vdym9nv3lf0fygnsl865b752hgw-gpgme-1.12.0-info
/nix/store/1m232jr5ki9293mhcvk51zqq68q344hd-gpgme-1.12.0
checking for references to /build in /nix/store/r8lk5vdym9nv3lf0fygnsl865b752hgw-gpgme-1.12.0-info...
```
