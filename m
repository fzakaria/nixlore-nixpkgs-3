From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cstore_fdw: 1.6.0 -> 1.6.1
Date: Thu, 09 Aug 2018 01:51:46 +0000
Message-ID: <44792.c411611398@nixpkgs.nixlore.dev>
In-Reply-To: <44792@nixpkgs.nixlore.dev>
References: <44792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44792#issuecomment-411611398
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44792&attempt_id=ba976ff2-5353-40d8-bcff-02680683ba65)

Attempted: cstore_fdw

Partial log (click to expand)
```
gcc -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Wendif-labels -Wmissing-format-attribute -Wformat-security -fno-strict-aliasing -fwrapv -fexcess-precision=standard -O2 -fPIC -shared -o cstore_fdw.so cstore.pb-c.o cstore_fdw.o cstore_writer.o cstore_reader.o cstore_metadata_serialization.o cstore_compression.o -L/nix/store/3bqfvwb57l9vwmv8g9rgzlpvy9kp527c-postgresql-9.6.9-lib/lib -L/nix/store/q0pfi80ji6pdccihqiy1ig18m2hzww7r-libxml2-2.9.8/lib  -Wl,--as-needed -Wl,-rpath,'/nix/store/3bqfvwb57l9vwmv8g9rgzlpvy9kp527c-postgresql-9.6.9-lib/lib',--enable-new-dtags  -lprotobuf-c
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g1v9mw02fal8z4lb825kb7sxa5wwimaq-cstore_fdw-1.6.1
shrinking /nix/store/g1v9mw02fal8z4lb825kb7sxa5wwimaq-cstore_fdw-1.6.1/lib/cstore_fdw.so
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g1v9mw02fal8z4lb825kb7sxa5wwimaq-cstore_fdw-1.6.1/lib
patching script interpreter paths in /nix/store/g1v9mw02fal8z4lb825kb7sxa5wwimaq-cstore_fdw-1.6.1
checking for references to /build in /nix/store/g1v9mw02fal8z4lb825kb7sxa5wwimaq-cstore_fdw-1.6.1...
/nix/store/g1v9mw02fal8z4lb825kb7sxa5wwimaq-cstore_fdw-1.6.1
```
