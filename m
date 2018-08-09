From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cstore_fdw: 1.6.0 -> 1.6.1
Date: Thu, 09 Aug 2018 01:57:03 +0000
Message-ID: <44792.c411612235@nixpkgs.nixlore.dev>
In-Reply-To: <44792@nixpkgs.nixlore.dev>
References: <44792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44792#issuecomment-411612235
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44792&attempt_id=d9b8d249-507b-49b6-af5b-47c437f1cd4a)

Attempted: cstore_fdw

Partial log (click to expand)
```
gcc -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Wendif-labels -Wmissing-format-attribute -Wformat-security -fno-strict-aliasing -fwrapv -fexcess-precision=standard -O2 -fPIC -shared -o cstore_fdw.so cstore.pb-c.o cstore_fdw.o cstore_writer.o cstore_reader.o cstore_metadata_serialization.o cstore_compression.o -L/nix/store/7lx4cw1fkqq563z6lwx8saaz6vl8x5gz-postgresql-9.6.9-lib/lib -L/nix/store/ihf9xjwm7d46nfcb5x696inpq9i8jgfc-libxml2-2.9.8/lib  -Wl,--as-needed -Wl,-rpath,'/nix/store/7lx4cw1fkqq563z6lwx8saaz6vl8x5gz-postgresql-9.6.9-lib/lib',--enable-new-dtags  -lprotobuf-c
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s4ba4dxiw6chw9jg3af655s4cj4vy8bd-cstore_fdw-1.6.1
shrinking /nix/store/s4ba4dxiw6chw9jg3af655s4cj4vy8bd-cstore_fdw-1.6.1/lib/cstore_fdw.so
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s4ba4dxiw6chw9jg3af655s4cj4vy8bd-cstore_fdw-1.6.1/lib
patching script interpreter paths in /nix/store/s4ba4dxiw6chw9jg3af655s4cj4vy8bd-cstore_fdw-1.6.1
checking for references to /build in /nix/store/s4ba4dxiw6chw9jg3af655s4cj4vy8bd-cstore_fdw-1.6.1...
/nix/store/s4ba4dxiw6chw9jg3af655s4cj4vy8bd-cstore_fdw-1.6.1
```
