From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] OpenCL things
Date: Mon, 12 Feb 2018 00:13:43 +0000
Message-ID: <34797.c364804097@nixpkgs.nixlore.dev>
In-Reply-To: <34797@nixpkgs.nixlore.dev>
References: <34797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34797#issuecomment-364804097
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34797&attempt_id=d0ee14ab-ac2d-40d1-a227-686fdf827423)

Partial log (click to expand)
```
make[3]: Leaving directory '/build/ocl-icd-2.2.10/tests'
make[2]: Leaving directory '/build/ocl-icd-2.2.10/tests'
make[1]: Leaving directory '/build/ocl-icd-2.2.10'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hz5mx7f8w9f8nlmskxdbx2gdkkbh5as9-ocl-icd-2.2.10
shrinking /nix/store/hz5mx7f8w9f8nlmskxdbx2gdkkbh5as9-ocl-icd-2.2.10/lib/libOpenCL.so.1.0.0
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hz5mx7f8w9f8nlmskxdbx2gdkkbh5as9-ocl-icd-2.2.10/lib
patching script interpreter paths in /nix/store/hz5mx7f8w9f8nlmskxdbx2gdkkbh5as9-ocl-icd-2.2.10
checking for references to /build in /nix/store/hz5mx7f8w9f8nlmskxdbx2gdkkbh5as9-ocl-icd-2.2.10...
```
