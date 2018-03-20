From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfixposix: 0.4.1 -> 0.4.3
Date: Tue, 20 Mar 2018 18:07:45 +0000
Message-ID: <37472.c374700327@nixpkgs.nixlore.dev>
In-Reply-To: <37472@nixpkgs.nixlore.dev>
References: <37472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37472#issuecomment-374700327
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37472&attempt_id=a2d1d0e9-65f6-40ba-9217-d52addfba414)

Attempted: libfixposix

Partial log (click to expand)
```
 /nix/store/c8bwnx988ckbw2igggv41s1mbd0v743m-coreutils-8.29/bin/install -c -m 644 src/libfixposix.pc '/nix/store/c6xz3nqf3hw1ck54lwqvnncvf71zg7rx-libfixposix-0.4.3/lib/pkgconfig'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c6xz3nqf3hw1ck54lwqvnncvf71zg7rx-libfixposix-0.4.3
shrinking /nix/store/c6xz3nqf3hw1ck54lwqvnncvf71zg7rx-libfixposix-0.4.3/lib/libfixposix.so.3.2.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/c6xz3nqf3hw1ck54lwqvnncvf71zg7rx-libfixposix-0.4.3/lib
patching script interpreter paths in /nix/store/c6xz3nqf3hw1ck54lwqvnncvf71zg7rx-libfixposix-0.4.3
checking for references to /build in /nix/store/c6xz3nqf3hw1ck54lwqvnncvf71zg7rx-libfixposix-0.4.3...
/nix/store/c6xz3nqf3hw1ck54lwqvnncvf71zg7rx-libfixposix-0.4.3
```
