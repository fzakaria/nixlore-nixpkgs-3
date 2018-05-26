From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urn: init at 0.7.1
Date: Sat, 26 May 2018 14:38:15 +0000
Message-ID: <40611.c392265617@nixpkgs.nixlore.dev>
In-Reply-To: <40611@nixpkgs.nixlore.dev>
References: <40611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40611#issuecomment-392265617
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40611&attempt_id=221ea62d-647a-40be-9a73-ea58be51798d)

Attempted: urn

Partial log (click to expand)
```
lua bin/urn.lua urn/cli.lisp -o bin/urn.lua -O2 --plugin plugins/fold-defgeneric.lisp --plugin plugins/fold-bool.lisp --shebang --chmod
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f840aw3j1idacq865rp9rag1zkkfzbhc-urn-0.7.1
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f840aw3j1idacq865rp9rag1zkkfzbhc-urn-0.7.1/lib  /nix/store/f840aw3j1idacq865rp9rag1zkkfzbhc-urn-0.7.1/bin
patching script interpreter paths in /nix/store/f840aw3j1idacq865rp9rag1zkkfzbhc-urn-0.7.1
/nix/store/f840aw3j1idacq865rp9rag1zkkfzbhc-urn-0.7.1/bin/.urn-wrapped: interpreter directive changed from "/usr/bin/env lua" to "/nix/store/9z6jmbd3nrr7zlrwvm0b55q2488qh54g-urn-rt-0.7.1/bin/lua"
checking for references to /build in /nix/store/f840aw3j1idacq865rp9rag1zkkfzbhc-urn-0.7.1...
/nix/store/f840aw3j1idacq865rp9rag1zkkfzbhc-urn-0.7.1
```
