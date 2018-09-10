From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonmagick: fix build
Date: Mon, 10 Sep 2018 09:39:23 +0000
Message-ID: <46469.c419851889@nixpkgs.nixlore.dev>
In-Reply-To: <46469@nixpkgs.nixlore.dev>
References: <46469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46469#issuecomment-419851889
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46469&attempt_id=bc61359d-f412-4a21-80b4-480f1e02bd71)

Attempted: pythonmagick

Partial log (click to expand)
```
make[2]: Leaving directory '/build/PythonMagick-0.9.16'
make[1]: Leaving directory '/build/PythonMagick-0.9.16'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ppilg9vjgvrq001md4grhiwms3ppr656-pythonmagick-0.9.16
shrinking /nix/store/ppilg9vjgvrq001md4grhiwms3ppr656-pythonmagick-0.9.16/lib/python2.7/site-packages/PythonMagick/_PythonMagick.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ppilg9vjgvrq001md4grhiwms3ppr656-pythonmagick-0.9.16/lib
patching script interpreter paths in /nix/store/ppilg9vjgvrq001md4grhiwms3ppr656-pythonmagick-0.9.16
checking for references to /build in /nix/store/ppilg9vjgvrq001md4grhiwms3ppr656-pythonmagick-0.9.16...
/nix/store/ppilg9vjgvrq001md4grhiwms3ppr656-pythonmagick-0.9.16
```
