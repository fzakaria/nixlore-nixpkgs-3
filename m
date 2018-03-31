From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdkafka: 0.11.3 -> 0.11.4
Date: Sat, 31 Mar 2018 12:54:48 +0000
Message-ID: <38215.c377691121@nixpkgs.nixlore.dev>
In-Reply-To: <38215@nixpkgs.nixlore.dev>
References: <38215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38215#issuecomment-377691121
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38215&attempt_id=f679f53e-8c96-49f5-a7ea-10d582e6e69b)

Attempted: rdkafka

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source/src-cpp'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p7dbh8kabl3bqr28icnkzp55s6636mpl-rdkafka-0.11.4
shrinking /nix/store/p7dbh8kabl3bqr28icnkzp55s6636mpl-rdkafka-0.11.4/lib/librdkafka.so.1
shrinking /nix/store/p7dbh8kabl3bqr28icnkzp55s6636mpl-rdkafka-0.11.4/lib/librdkafka++.so.1
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/p7dbh8kabl3bqr28icnkzp55s6636mpl-rdkafka-0.11.4/lib
patching script interpreter paths in /nix/store/p7dbh8kabl3bqr28icnkzp55s6636mpl-rdkafka-0.11.4
checking for references to /build in /nix/store/p7dbh8kabl3bqr28icnkzp55s6636mpl-rdkafka-0.11.4...
/nix/store/p7dbh8kabl3bqr28icnkzp55s6636mpl-rdkafka-0.11.4
```
