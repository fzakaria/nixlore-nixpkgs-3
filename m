From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntl: 11.2.1 -> 11.3.0
Date: Sat, 18 Aug 2018 12:23:49 +0000
Message-ID: <45301.c414054428@nixpkgs.nixlore.dev>
In-Reply-To: <45301@nixpkgs.nixlore.dev>
References: <45301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45301#issuecomment-414054428
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45301&attempt_id=7bf097b6-e812-499e-a3c5-0d7bb145b1de)

Attempted: ntl

Partial log (click to expand)
```
libtool: install: cp -p .libs/libntl.lai /nix/store/nx90zp3ipla5b4ridlhaw3a6ci9nbgpz-ntl-11.3.0/lib/libntl.la
libtool: install: cp -p .libs/libntl.a /nix/store/nx90zp3ipla5b4ridlhaw3a6ci9nbgpz-ntl-11.3.0/lib/libntl.a
libtool: install: chmod 644 /nix/store/nx90zp3ipla5b4ridlhaw3a6ci9nbgpz-ntl-11.3.0/lib/libntl.a
libtool: install: ranlib /nix/store/nx90zp3ipla5b4ridlhaw3a6ci9nbgpz-ntl-11.3.0/lib/libntl.a
ranlib: file: /nix/store/nx90zp3ipla5b4ridlhaw3a6ci9nbgpz-ntl-11.3.0/lib/libntl.a(pd_FFT.o) has no symbols
post-installation fixup
strip is /nix/store/bg39mxc401qqxgjasxfgardi6xl2ikmc-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nx90zp3ipla5b4ridlhaw3a6ci9nbgpz-ntl-11.3.0/lib
patching script interpreter paths in /nix/store/nx90zp3ipla5b4ridlhaw3a6ci9nbgpz-ntl-11.3.0
/nix/store/nx90zp3ipla5b4ridlhaw3a6ci9nbgpz-ntl-11.3.0
```
