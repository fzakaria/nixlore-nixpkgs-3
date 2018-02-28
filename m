From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclap: 1.2.1 -> 1.2.2
Date: Wed, 28 Feb 2018 18:03:52 +0000
Message-ID: <36045.c369327907@nixpkgs.nixlore.dev>
In-Reply-To: <36045@nixpkgs.nixlore.dev>
References: <36045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36045#issuecomment-369327907
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36045&attempt_id=5036372e-dabe-43b3-bf4c-7fcdd115d3fb)

Partial log (click to expand)
```
 /nix/store/zwa643yj8xw3jfsv1x349qy7d2fbzdz3-coreutils-8.29/bin/install -c -m 644 tclap.pc '/nix/store/br2i1n1b01srv5brx86q4g63rr6jm31b-tclap-1.2.2/lib/pkgconfig'
make[2]: Leaving directory '/build/tclap-1.2.2'
make[1]: Leaving directory '/build/tclap-1.2.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/br2i1n1b01srv5brx86q4g63rr6jm31b-tclap-1.2.2
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/br2i1n1b01srv5brx86q4g63rr6jm31b-tclap-1.2.2/lib
patching script interpreter paths in /nix/store/br2i1n1b01srv5brx86q4g63rr6jm31b-tclap-1.2.2
checking for references to /build in /nix/store/br2i1n1b01srv5brx86q4g63rr6jm31b-tclap-1.2.2...
/nix/store/br2i1n1b01srv5brx86q4g63rr6jm31b-tclap-1.2.2
```
