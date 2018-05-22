From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.iris: init at 3.1.0
Date: Tue, 22 May 2018 05:36:54 +0000
Message-ID: <40909.c390868654@nixpkgs.nixlore.dev>
In-Reply-To: <40909@nixpkgs.nixlore.dev>
References: <40909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40909#issuecomment-390868654
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40909&attempt_id=b25f42f0-84b7-4da6-9c46-0ff2d5f16618)

Attempted: coqPackages.iris, coqPackages_8_8.iris

Partial log (click to expand)
```
Makefile.coq:398: warning: overriding recipe for target 'quick2vo'
Makefile.coq:387: warning: ignoring old recipe for target 'quick2vo'
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b437ls6js2zbihjngr16yx79hglv58c7-coq8.8-iris-3.1.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b437ls6js2zbihjngr16yx79hglv58c7-coq8.8-iris-3.1.0/lib
patching script interpreter paths in /nix/store/b437ls6js2zbihjngr16yx79hglv58c7-coq8.8-iris-3.1.0
checking for references to /build in /nix/store/b437ls6js2zbihjngr16yx79hglv58c7-coq8.8-iris-3.1.0...
```
