From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifdnfc: init at 2016-03-01
Date: Mon, 01 Oct 2018 22:38:59 +0000
Message-ID: <47625.c426087649@nixpkgs.nixlore.dev>
In-Reply-To: <47625@nixpkgs.nixlore.dev>
References: <47625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47625#issuecomment-426087649
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47625&attempt_id=6d2a3d00-bb72-464e-a86a-1634d6c20f9f)

Attempted: ifdnfc

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x53ifh4sslqdjglvh0psa6mbnblpccqv-ifdnfc-2016-03-01
shrinking /nix/store/x53ifh4sslqdjglvh0psa6mbnblpccqv-ifdnfc-2016-03-01/pcsc/drivers/ifdnfc.bundle/Contents/Linux/libifdnfc.so.0.1.4
shrinking /nix/store/x53ifh4sslqdjglvh0psa6mbnblpccqv-ifdnfc-2016-03-01/bin/ifdnfc-activate
shrinking /nix/store/x53ifh4sslqdjglvh0psa6mbnblpccqv-ifdnfc-2016-03-01/lib/libifdnfc.so.0.0.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x53ifh4sslqdjglvh0psa6mbnblpccqv-ifdnfc-2016-03-01/lib  /nix/store/x53ifh4sslqdjglvh0psa6mbnblpccqv-ifdnfc-2016-03-01/bin
patching script interpreter paths in /nix/store/x53ifh4sslqdjglvh0psa6mbnblpccqv-ifdnfc-2016-03-01
checking for references to /build in /nix/store/x53ifh4sslqdjglvh0psa6mbnblpccqv-ifdnfc-2016-03-01...
/nix/store/x53ifh4sslqdjglvh0psa6mbnblpccqv-ifdnfc-2016-03-01
```
