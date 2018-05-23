From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zziplib: 0.13.68 -> 0.13.69
Date: Wed, 23 May 2018 23:55:20 +0000
Message-ID: <41004.c391540330@nixpkgs.nixlore.dev>
In-Reply-To: <41004@nixpkgs.nixlore.dev>
References: <41004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41004#issuecomment-391540330
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41004&attempt_id=e2c01fef-eecb-4151-9c8e-219b2ffe3971)

Attempted: zziplib

Partial log (click to expand)
```
make[3]: Nothing to be done for 'install-exec-am'.
make[3]: Nothing to be done for 'install-data-am'.
make[3]: Leaving directory '/private/tmp/nix-build-zziplib-0.13.69.drv-0/zziplib-0.13.69/x86_64-apple-darwin17.3.0'
make[2]: Leaving directory '/private/tmp/nix-build-zziplib-0.13.69.drv-0/zziplib-0.13.69/x86_64-apple-darwin17.3.0'
make[1]: Leaving directory '/private/tmp/nix-build-zziplib-0.13.69.drv-0/zziplib-0.13.69/x86_64-apple-darwin17.3.0'
post-installation fixup
gzipping man pages under /nix/store/wsd7s8mmpb2qd7yrm6ma7299aszljrlq-zziplib-0.13.69/share/man/
strip is /nix/store/8v9y23q86l8y6kip8110m0d3343ar3al-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wsd7s8mmpb2qd7yrm6ma7299aszljrlq-zziplib-0.13.69/lib  /nix/store/wsd7s8mmpb2qd7yrm6ma7299aszljrlq-zziplib-0.13.69/bin
patching script interpreter paths in /nix/store/wsd7s8mmpb2qd7yrm6ma7299aszljrlq-zziplib-0.13.69
```
