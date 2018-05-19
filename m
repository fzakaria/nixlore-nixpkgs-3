From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmd,dtools,dub: 2.079.0 -> 2.079.1 and wrap ldc2 binary with $CC
Date: Sat, 19 May 2018 22:25:46 +0000
Message-ID: <40228.c390436703@nixpkgs.nixlore.dev>
In-Reply-To: <40228@nixpkgs.nixlore.dev>
References: <40228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40228#issuecomment-390436703
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40228&attempt_id=0432c920-704e-40d9-af24-242af7390ce3)

Attempted: dmd, dtools, dub, ldc

Partial log (click to expand)
```

Total Test time (real) =  34.47 sec
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zrw5hxv62gmc8gh75wiqy6053xi7f0i7-ldcUnittests-1.8.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/zrw5hxv62gmc8gh75wiqy6053xi7f0i7-ldcUnittests-1.8.0
checking for references to /build in /nix/store/zrw5hxv62gmc8gh75wiqy6053xi7f0i7-ldcUnittests-1.8.0...
building '/nix/store/1fdwk5p7jc2ggwjcp11927sxi5xca308-ldc-1.8.0.drv'...
installing
```
