From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libzdb: 3.0 -> 3.1
Date: Fri, 09 Mar 2018 07:53:49 +0000
Message-ID: <36614.c371739569@nixpkgs.nixlore.dev>
In-Reply-To: <36614@nixpkgs.nixlore.dev>
References: <36614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36614#issuecomment-371739569
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36614&attempt_id=add92780-9094-461e-8fc9-78590f6bceb7)

Partial log (click to expand)
```
make[2]: Leaving directory '/build/libzdb-3.1/test'
make[1]: Leaving directory '/build/libzdb-3.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8haxa3401xazdq15lj8yqakprn8phs2b-libzdb-3.1
shrinking /nix/store/8haxa3401xazdq15lj8yqakprn8phs2b-libzdb-3.1/lib/libzdb.so.11.0.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8haxa3401xazdq15lj8yqakprn8phs2b-libzdb-3.1/lib
patching script interpreter paths in /nix/store/8haxa3401xazdq15lj8yqakprn8phs2b-libzdb-3.1
checking for references to /build in /nix/store/8haxa3401xazdq15lj8yqakprn8phs2b-libzdb-3.1...
/nix/store/8haxa3401xazdq15lj8yqakprn8phs2b-libzdb-3.1
```
