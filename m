From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add mill build tool
Date: Thu, 29 Nov 2018 16:20:41 +0000
Message-ID: <51110.c442895713@nixpkgs.nixlore.dev>
In-Reply-To: <51110@nixpkgs.nixlore.dev>
References: <51110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51110#issuecomment-442895713
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51110&attempt_id=ee7836fe-b743-4052-9df0-09a45626dcad)

Attempted: mill

Partial log (click to expand)
```
configuring
no configure script, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/imc6ypa31lmzp1zlia8xikb82n0dkdb0-mill-0.3.5
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/imc6ypa31lmzp1zlia8xikb82n0dkdb0-mill-0.3.5/bin
patching script interpreter paths in /nix/store/imc6ypa31lmzp1zlia8xikb82n0dkdb0-mill-0.3.5
checking for references to /build in /nix/store/imc6ypa31lmzp1zlia8xikb82n0dkdb0-mill-0.3.5...
/nix/store/imc6ypa31lmzp1zlia8xikb82n0dkdb0-mill-0.3.5
```
