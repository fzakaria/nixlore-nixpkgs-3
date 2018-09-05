From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocode: c7fddb39 -> 00e7f5ac
Date: Wed, 05 Sep 2018 17:46:00 +0000
Message-ID: <46107.c418819486@nixpkgs.nixlore.dev>
In-Reply-To: <46107@nixpkgs.nixlore.dev>
References: <46107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46107#issuecomment-418819486
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46107&attempt_id=8ee10b35-6559-40b2-82fd-d76885bc43db)

Attempted: gocode

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/is0ksaz99zm9d1nc4kwjiw7jpjqb87r8-gocode-20180727-00e7f5a-bin
shrinking /nix/store/is0ksaz99zm9d1nc4kwjiw7jpjqb87r8-gocode-20180727-00e7f5a-bin/bin/gocode
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/is0ksaz99zm9d1nc4kwjiw7jpjqb87r8-gocode-20180727-00e7f5a-bin/bin
patching script interpreter paths in /nix/store/is0ksaz99zm9d1nc4kwjiw7jpjqb87r8-gocode-20180727-00e7f5a-bin
checking for references to /build in /nix/store/is0ksaz99zm9d1nc4kwjiw7jpjqb87r8-gocode-20180727-00e7f5a-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/is0ksaz99zm9d1nc4kwjiw7jpjqb87r8-gocode-20180727-00e7f5a-bin
```
