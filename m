From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf4: fix build on aarch64-linux
Date: Sun, 23 Sep 2018 21:51:14 +0000
Message-ID: <47209.c423850652@nixpkgs.nixlore.dev>
In-Reply-To: <47209@nixpkgs.nixlore.dev>
References: <47209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47209#issuecomment-423850652
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47209&attempt_id=09c97684-d65d-457e-bfa3-d64e225ea9d1)

Attempted: hdf4

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/3cjrvdi8rc445v2nydz2knc4mkh456ml-hdf-4.2.14-dev
checking for references to /build in /nix/store/3cjrvdi8rc445v2nydz2knc4mkh456ml-hdf-4.2.14-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/0axqgc6d9phb0wz3lk2z1hpkn5al2k6c-hdf-4.2.14
shrinking /nix/store/0axqgc6d9phb0wz3lk2z1hpkn5al2k6c-hdf-4.2.14/lib/libmfhdf.so.4.2.14
shrinking /nix/store/0axqgc6d9phb0wz3lk2z1hpkn5al2k6c-hdf-4.2.14/lib/libhdf.so.4.2.14
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0axqgc6d9phb0wz3lk2z1hpkn5al2k6c-hdf-4.2.14/lib
patching script interpreter paths in /nix/store/0axqgc6d9phb0wz3lk2z1hpkn5al2k6c-hdf-4.2.14
checking for references to /build in /nix/store/0axqgc6d9phb0wz3lk2z1hpkn5al2k6c-hdf-4.2.14...
/nix/store/syv5d0imq30j4qqjrqb9zwkcrbbwql36-hdf-4.2.14-bin
```
