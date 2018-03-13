From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: add headers output
Date: Tue, 13 Mar 2018 17:18:47 +0000
Message-ID: <36910.c372746637@nixpkgs.nixlore.dev>
In-Reply-To: <36910@nixpkgs.nixlore.dev>
References: <36910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36910#issuecomment-372746637
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36910&attempt_id=680a54a7-c5ad-48c0-93fe-6e2ae62c1cdd)

Attempted: nodejs

Partial log (click to expand)
```
gzipping man pages under /nix/store/zqk3avbg7pnp3f0i1xvcm0b60klyl64p-nodejs-6.13.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zqk3avbg7pnp3f0i1xvcm0b60klyl64p-nodejs-6.13.0/lib  /nix/store/zqk3avbg7pnp3f0i1xvcm0b60klyl64p-nodejs-6.13.0/bin 
patching script interpreter paths in /nix/store/zqk3avbg7pnp3f0i1xvcm0b60klyl64p-nodejs-6.13.0
checking for references to /tmp/nix-build-nodejs-6.13.0.drv-0 in /nix/store/zqk3avbg7pnp3f0i1xvcm0b60klyl64p-nodejs-6.13.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/6xspgmbaiirfxxx21b75rd7kgc97r6ad-nodejs-6.13.0-headers
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/6xspgmbaiirfxxx21b75rd7kgc97r6ad-nodejs-6.13.0-headers
checking for references to /tmp/nix-build-nodejs-6.13.0.drv-0 in /nix/store/6xspgmbaiirfxxx21b75rd7kgc97r6ad-nodejs-6.13.0-headers...
/nix/store/zqk3avbg7pnp3f0i1xvcm0b60klyl64p-nodejs-6.13.0
```
