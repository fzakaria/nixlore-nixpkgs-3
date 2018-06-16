From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix the problem of kiwisolver not compling in macOS
Date: Sat, 16 Jun 2018 00:25:55 +0000
Message-ID: <42074.c397772452@nixpkgs.nixlore.dev>
In-Reply-To: <42074@nixpkgs.nixlore.dev>
References: <42074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42074#issuecomment-397772452
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42074&attempt_id=fd2e76f9-0ffd-4d3f-aaa8-39789cd36926)

Attempted: python.pkgs.kiwisolver, python3.pkgs.kiwisolver

Partial log (click to expand)
```
Requirement already satisfied: setuptools in /nix/store/lwxw4x7admq2b4mgz32cgjf60jxbzqy4-python3.6-bootstrapped-pip-10.0.1/lib/python3.6/site-packages (from kiwisolver==1.0.1) (39.2.0)
Installing collected packages: kiwisolver
Successfully installed kiwisolver-1.0.1
/private/tmp/nix-build-python3.6-kiwisolver-1.0.1.drv-0/kiwisolver-1.0.1
post-installation fixup
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4xy3fqxcn7ryhal2m262bmaf149pw90p-python3.6-kiwisolver-1.0.1/lib
patching script interpreter paths in /nix/store/4xy3fqxcn7ryhal2m262bmaf149pw90p-python3.6-kiwisolver-1.0.1
/nix/store/i6645ha2y6immff28c117m5k43lmxi8a-python2.7-kiwisolver-1.0.1
/nix/store/4xy3fqxcn7ryhal2m262bmaf149pw90p-python3.6-kiwisolver-1.0.1
```
