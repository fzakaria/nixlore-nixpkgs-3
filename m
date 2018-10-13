From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.amqplib: 0.6.1 -> 1.0.2
Date: Sat, 13 Oct 2018 08:00:31 +0000
Message-ID: <48181.c429520715@nixpkgs.nixlore.dev>
In-Reply-To: <48181@nixpkgs.nixlore.dev>
References: <48181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48181#issuecomment-429520715
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48181&attempt_id=f39bc869-16cd-4231-8825-c2453be7a856)

Attempted: pythonPackages.amqplib

Partial log (click to expand)
```
/private/tmp/nix-build-python2.7-amqplib-1.0.2.drv-0/amqplib-1.0.2/dist /private/tmp/nix-build-python2.7-amqplib-1.0.2.drv-0/amqplib-1.0.2
Processing ./amqplib-1.0.2-py2-none-any.whl
Installing collected packages: amqplib
Successfully installed amqplib-1.0.2
/private/tmp/nix-build-python2.7-amqplib-1.0.2.drv-0/amqplib-1.0.2
post-installation fixup
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jhaalcdwnvabigiy1mi17xw5yhmn1pl5-python2.7-amqplib-1.0.2/lib
patching script interpreter paths in /nix/store/jhaalcdwnvabigiy1mi17xw5yhmn1pl5-python2.7-amqplib-1.0.2
/nix/store/jhaalcdwnvabigiy1mi17xw5yhmn1pl5-python2.7-amqplib-1.0.2
```
