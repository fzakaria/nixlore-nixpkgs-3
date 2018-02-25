From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browserpass: 2.0.10 -> 2.0.11
Date: Sun, 25 Feb 2018 21:35:57 +0000
Message-ID: <35574.c368346901@nixpkgs.nixlore.dev>
In-Reply-To: <35574@nixpkgs.nixlore.dev>
References: <35574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35574#issuecomment-368346901
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35574&attempt_id=1fa5b55b-4bf0-4ec5-8d7e-7167b9ea287d)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9kvlg1r91rvdqmvjlva1jwk2znsbj5l3-browserpass-2.0.11-bin/lib  /nix/store/9kvlg1r91rvdqmvjlva1jwk2znsbj5l3-browserpass-2.0.11-bin/bin 
patching script interpreter paths in /nix/store/9kvlg1r91rvdqmvjlva1jwk2znsbj5l3-browserpass-2.0.11-bin
checking for references to /tmp/nix-build-browserpass-2.0.11.drv-0 in /nix/store/9kvlg1r91rvdqmvjlva1jwk2znsbj5l3-browserpass-2.0.11-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/qf2xdl6j3fd0zhcv0j3rcxffv0bqw7c3-browserpass-2.0.11
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/qf2xdl6j3fd0zhcv0j3rcxffv0bqw7c3-browserpass-2.0.11
/nix/store/qf2xdl6j3fd0zhcv0j3rcxffv0bqw7c3-browserpass-2.0.11/share/go/src/github.com/dannyvankooten/browserpass/install.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-browserpass-2.0.11.drv-0 in /nix/store/qf2xdl6j3fd0zhcv0j3rcxffv0bqw7c3-browserpass-2.0.11...
/nix/store/9kvlg1r91rvdqmvjlva1jwk2znsbj5l3-browserpass-2.0.11-bin
```
