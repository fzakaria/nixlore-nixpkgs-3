From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cstore_fdw: 1.6.1 -> 1.6.2
Date: Fri, 07 Sep 2018 06:52:45 +0000
Message-ID: <46291.c419341375@nixpkgs.nixlore.dev>
In-Reply-To: <46291@nixpkgs.nixlore.dev>
References: <46291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46291#issuecomment-419341375
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46291&attempt_id=da98de87-71f9-4485-9bd3-7712c7ed7d5c)

Attempted: cstore_fdw

Partial log (click to expand)
```
cc -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Wendif-labels -Wmissing-format-attribute -Wformat-security -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-format-truncation -O2 -fPIC -shared -o cstore_fdw.so cstore.pb-c.o cstore_fdw.o cstore_writer.o cstore_reader.o cstore_metadata_serialization.o cstore_compression.o -L/nix/store/06ana7c4spn3r1hcc2k08kqkg61xhxfh-postgresql-9.6.10-lib/lib   -L/nix/store/ijk008za5ind7pghidwybll402s8x4x6-libxml2-2.9.8/lib  -Wl,--as-needed -Wl,-rpath,'/nix/store/06ana7c4spn3r1hcc2k08kqkg61xhxfh-postgresql-9.6.10-lib/lib',--enable-new-dtags  -lprotobuf-c
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/489vv44kymclizlzggihakbfjvh7v1v7-cstore_fdw-1.6.2
shrinking /nix/store/489vv44kymclizlzggihakbfjvh7v1v7-cstore_fdw-1.6.2/lib/cstore_fdw.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/489vv44kymclizlzggihakbfjvh7v1v7-cstore_fdw-1.6.2/lib
patching script interpreter paths in /nix/store/489vv44kymclizlzggihakbfjvh7v1v7-cstore_fdw-1.6.2
checking for references to /build in /nix/store/489vv44kymclizlzggihakbfjvh7v1v7-cstore_fdw-1.6.2...
/nix/store/489vv44kymclizlzggihakbfjvh7v1v7-cstore_fdw-1.6.2
```
