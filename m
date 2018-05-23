From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fplll: 5.2.0 -> 5.2.1, pythonPackages.fpylll: 0.3.0dev -> 0.4.0dev
Date: Wed, 23 May 2018 14:54:19 +0000
Message-ID: <40995.c391377565@nixpkgs.nixlore.dev>
In-Reply-To: <40995@nixpkgs.nixlore.dev>
References: <40995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40995#issuecomment-391377565
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40995&attempt_id=3ebd24d6-efaf-4ffc-a3df-b3c3592dff92)

Attempted: fplll

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/6dax7pf10na7mr4syy8v0dbwsaiixzcy-fplll-5.2.1
shrinking /nix/store/6dax7pf10na7mr4syy8v0dbwsaiixzcy-fplll-5.2.1/lib/libfplll.so.5.0.0
shrinking /nix/store/6dax7pf10na7mr4syy8v0dbwsaiixzcy-fplll-5.2.1/bin/fplll
shrinking /nix/store/6dax7pf10na7mr4syy8v0dbwsaiixzcy-fplll-5.2.1/bin/latticegen
shrinking /nix/store/6dax7pf10na7mr4syy8v0dbwsaiixzcy-fplll-5.2.1/bin/latsieve
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6dax7pf10na7mr4syy8v0dbwsaiixzcy-fplll-5.2.1/lib  /nix/store/6dax7pf10na7mr4syy8v0dbwsaiixzcy-fplll-5.2.1/bin
patching script interpreter paths in /nix/store/6dax7pf10na7mr4syy8v0dbwsaiixzcy-fplll-5.2.1
checking for references to /build in /nix/store/6dax7pf10na7mr4syy8v0dbwsaiixzcy-fplll-5.2.1...
/nix/store/6dax7pf10na7mr4syy8v0dbwsaiixzcy-fplll-5.2.1
```
