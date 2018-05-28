From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urn: init at 0.7.1
Date: Mon, 28 May 2018 19:52:53 +0000
Message-ID: <40611.c392594124@nixpkgs.nixlore.dev>
In-Reply-To: <40611@nixpkgs.nixlore.dev>
References: <40611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40611#issuecomment-392594124
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40611&attempt_id=3be9a8ae-daf5-42bf-b2a0-2c1bb31f305b)

Attempted: urn

Partial log (click to expand)
```
lua bin/urn.lua urn/cli.lisp -o bin/urn.lua -O2 --plugin plugins/fold-defgeneric.lisp --plugin plugins/fold-bool.lisp --shebang --chmod
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w2bxwkrxd3ypbk5a117f5z653ay7zlj5-urn-0.7.1
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w2bxwkrxd3ypbk5a117f5z653ay7zlj5-urn-0.7.1/lib  /nix/store/w2bxwkrxd3ypbk5a117f5z653ay7zlj5-urn-0.7.1/bin
patching script interpreter paths in /nix/store/w2bxwkrxd3ypbk5a117f5z653ay7zlj5-urn-0.7.1
/nix/store/w2bxwkrxd3ypbk5a117f5z653ay7zlj5-urn-0.7.1/bin/.urn-wrapped: interpreter directive changed from "/usr/bin/env lua" to "/nix/store/h32w6mp1fpff6ayxa3x9hk3pz3p0rlbw-urn-rt-0.7.1/bin/lua"
checking for references to /build in /nix/store/w2bxwkrxd3ypbk5a117f5z653ay7zlj5-urn-0.7.1...
/nix/store/w2bxwkrxd3ypbk5a117f5z653ay7zlj5-urn-0.7.1
```
