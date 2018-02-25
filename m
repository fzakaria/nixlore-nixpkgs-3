From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certstrap: 1.0.1 -> 1.1.1
Date: Sun, 25 Feb 2018 22:30:58 +0000
Message-ID: <35586.c368351335@nixpkgs.nixlore.dev>
In-Reply-To: <35586@nixpkgs.nixlore.dev>
References: <35586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35586#issuecomment-368351335
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35586&attempt_id=0c631a52-ea07-42c1-9168-56923ccaa98a)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/ysm8fw6liwvqvnwk4yds5xz5md7vi42y-certstrap-1.1.1-bin/bin 
patching script interpreter paths in /nix/store/ysm8fw6liwvqvnwk4yds5xz5md7vi42y-certstrap-1.1.1-bin
checking for references to /tmp/nix-build-certstrap-1.1.1.drv-0 in /nix/store/ysm8fw6liwvqvnwk4yds5xz5md7vi42y-certstrap-1.1.1-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/9i6zrckm1vifd7sb3wb9ry21qkcvvmv7-certstrap-1.1.1
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/9i6zrckm1vifd7sb3wb9ry21qkcvvmv7-certstrap-1.1.1
/nix/store/9i6zrckm1vifd7sb3wb9ry21qkcvvmv7-certstrap-1.1.1/share/go/src/github.com/square/certstrap/test: interpreter directive changed from "/bin/bash -e" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash -e"
/nix/store/9i6zrckm1vifd7sb3wb9ry21qkcvvmv7-certstrap-1.1.1/share/go/src/github.com/square/certstrap/build: interpreter directive changed from "/bin/bash -e" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash -e"
checking for references to /tmp/nix-build-certstrap-1.1.1.drv-0 in /nix/store/9i6zrckm1vifd7sb3wb9ry21qkcvvmv7-certstrap-1.1.1...
/nix/store/ysm8fw6liwvqvnwk4yds5xz5md7vi42y-certstrap-1.1.1-bin
```
