From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sqlite: 3.24.0 -> 3.25.3
Date: Tue, 06 Nov 2018 05:34:38 +0000
Message-ID: <46852.c436136476@nixpkgs.nixlore.dev>
In-Reply-To: <46852@nixpkgs.nixlore.dev>
References: <46852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46852#issuecomment-436136476
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46852&attempt_id=4bdebc9e-b06b-464f-8974-78b45126041c)

Attempted: sqlite

Partial log (click to expand)
```
checking for references to /build in /nix/store/8ldbbhdjs6macysi7v2n9hc3p2y0pa6j-sqlite-3.25.3-dev...
separating debug info from /nix/store/zq6h5nj2zw1m00lj4bwsza8brd5frghd-sqlite-3.25.3/lib/libsqlite3.so.0.8.6 (build ID d2487b9735b7634ff09de6a0fb26ae002ef860a6)
shrinking RPATHs of ELF executables and libraries in /nix/store/zq6h5nj2zw1m00lj4bwsza8brd5frghd-sqlite-3.25.3
shrinking /nix/store/zq6h5nj2zw1m00lj4bwsza8brd5frghd-sqlite-3.25.3/lib/libsqlite3.so.0.8.6
patching script interpreter paths in /nix/store/zq6h5nj2zw1m00lj4bwsza8brd5frghd-sqlite-3.25.3
checking for references to /build in /nix/store/zq6h5nj2zw1m00lj4bwsza8brd5frghd-sqlite-3.25.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/vyjv0cn7hyafl79hbhc685bk5pdpklp9-sqlite-3.25.3-debug
patching script interpreter paths in /nix/store/vyjv0cn7hyafl79hbhc685bk5pdpklp9-sqlite-3.25.3-debug
checking for references to /build in /nix/store/vyjv0cn7hyafl79hbhc685bk5pdpklp9-sqlite-3.25.3-debug...
/nix/store/4h306s70k0zy74l1cckh84dbiydv1d8q-sqlite-3.25.3-bin
```
