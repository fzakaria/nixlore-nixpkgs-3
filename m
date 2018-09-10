From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonmagick: fix build
Date: Mon, 10 Sep 2018 10:00:53 +0000
Message-ID: <46469.c419858093@nixpkgs.nixlore.dev>
In-Reply-To: <46469@nixpkgs.nixlore.dev>
References: <46469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46469#issuecomment-419858093
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46469&attempt_id=bb7aaa8b-8a7f-4612-9519-b286e9e7fcf0)

Attempted: pythonmagick

Partial log (click to expand)
```
make[2]: Leaving directory '/build/PythonMagick-0.9.16'
make[1]: Leaving directory '/build/PythonMagick-0.9.16'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bwg55c7c72av69ix20ki2x0xbvcrjq1b-pythonmagick-0.9.16
shrinking /nix/store/bwg55c7c72av69ix20ki2x0xbvcrjq1b-pythonmagick-0.9.16/lib/python2.7/site-packages/PythonMagick/_PythonMagick.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bwg55c7c72av69ix20ki2x0xbvcrjq1b-pythonmagick-0.9.16/lib
patching script interpreter paths in /nix/store/bwg55c7c72av69ix20ki2x0xbvcrjq1b-pythonmagick-0.9.16
checking for references to /build in /nix/store/bwg55c7c72av69ix20ki2x0xbvcrjq1b-pythonmagick-0.9.16...
/nix/store/bwg55c7c72av69ix20ki2x0xbvcrjq1b-pythonmagick-0.9.16
```
