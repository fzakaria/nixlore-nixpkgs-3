From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duo-unix: 1.10.4 -> 1.10.5
Date: Wed, 03 Oct 2018 21:47:29 +0000
Message-ID: <47819.c426815085@nixpkgs.nixlore.dev>
In-Reply-To: <47819@nixpkgs.nixlore.dev>
References: <47819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47819#issuecomment-426815085
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47819&attempt_id=b48be40d-5014-46c4-95d2-7dd51c5e440e)

Attempted: duo-unix

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hs3skngj53ymrwc6xjmm1kspa9mn4cf1-duo-unix-1.10.5
shrinking /nix/store/hs3skngj53ymrwc6xjmm1kspa9mn4cf1-duo-unix-1.10.5/sbin/login_duo
shrinking /nix/store/hs3skngj53ymrwc6xjmm1kspa9mn4cf1-duo-unix-1.10.5/lib/security/pam_duo.so
gzipping man pages under /nix/store/hs3skngj53ymrwc6xjmm1kspa9mn4cf1-duo-unix-1.10.5/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hs3skngj53ymrwc6xjmm1kspa9mn4cf1-duo-unix-1.10.5/lib  /nix/store/hs3skngj53ymrwc6xjmm1kspa9mn4cf1-duo-unix-1.10.5/sbin
patching script interpreter paths in /nix/store/hs3skngj53ymrwc6xjmm1kspa9mn4cf1-duo-unix-1.10.5
checking for references to /build in /nix/store/hs3skngj53ymrwc6xjmm1kspa9mn4cf1-duo-unix-1.10.5...
moving /nix/store/hs3skngj53ymrwc6xjmm1kspa9mn4cf1-duo-unix-1.10.5/sbin/* to /nix/store/hs3skngj53ymrwc6xjmm1kspa9mn4cf1-duo-unix-1.10.5/bin
```
