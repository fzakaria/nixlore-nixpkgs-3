From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] OpenCL things
Date: Mon, 12 Feb 2018 00:14:06 +0000
Message-ID: <34797.c364804128@nixpkgs.nixlore.dev>
In-Reply-To: <34797@nixpkgs.nixlore.dev>
References: <34797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34797#issuecomment-364804128
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34797&attempt_id=c2c54aac-b006-4f14-85df-58d693ff08cd)

Partial log (click to expand)
```
make[2]: Leaving directory '/build/ocl-icd-2.2.10/tests'
make[1]: Leaving directory '/build/ocl-icd-2.2.10'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h03hcc81sb8xk6vxjzs40zs0c9ncidni-ocl-icd-2.2.10
shrinking /nix/store/h03hcc81sb8xk6vxjzs40zs0c9ncidni-ocl-icd-2.2.10/lib/libOpenCL.so.1.0.0
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/h03hcc81sb8xk6vxjzs40zs0c9ncidni-ocl-icd-2.2.10/lib
patching script interpreter paths in /nix/store/h03hcc81sb8xk6vxjzs40zs0c9ncidni-ocl-icd-2.2.10
checking for references to /build in /nix/store/h03hcc81sb8xk6vxjzs40zs0c9ncidni-ocl-icd-2.2.10...
/nix/store/h03hcc81sb8xk6vxjzs40zs0c9ncidni-ocl-icd-2.2.10
```
