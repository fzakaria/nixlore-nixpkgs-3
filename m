From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapnik: 3.0.20 -> 3.0.21
Date: Sun, 14 Oct 2018 13:45:51 +0000
Message-ID: <48398.c429627750@nixpkgs.nixlore.dev>
In-Reply-To: <48398@nixpkgs.nixlore.dev>
References: <48398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48398#issuecomment-429627750
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48398&attempt_id=b5a130d9-d401-44cd-a250-2498dded9a2f)

Attempted: mapnik

Partial log (click to expand)
```
shrinking /nix/store/bx5vm8h3fwq5z5kk8p76rgp9drhf2fqb-mapnik-3.0.21/lib/mapnik/input/geojson.input
shrinking /nix/store/bx5vm8h3fwq5z5kk8p76rgp9drhf2fqb-mapnik-3.0.21/lib/mapnik/input/gdal.input
shrinking /nix/store/bx5vm8h3fwq5z5kk8p76rgp9drhf2fqb-mapnik-3.0.21/lib/mapnik/input/csv.input
shrinking /nix/store/bx5vm8h3fwq5z5kk8p76rgp9drhf2fqb-mapnik-3.0.21/lib/libmapnik.so.3.0.21
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bx5vm8h3fwq5z5kk8p76rgp9drhf2fqb-mapnik-3.0.21/lib  /nix/store/bx5vm8h3fwq5z5kk8p76rgp9drhf2fqb-mapnik-3.0.21/bin
patching script interpreter paths in /nix/store/bx5vm8h3fwq5z5kk8p76rgp9drhf2fqb-mapnik-3.0.21
/nix/store/bx5vm8h3fwq5z5kk8p76rgp9drhf2fqb-mapnik-3.0.21/bin/mapnik-config: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/bx5vm8h3fwq5z5kk8p76rgp9drhf2fqb-mapnik-3.0.21...
/nix/store/bx5vm8h3fwq5z5kk8p76rgp9drhf2fqb-mapnik-3.0.21
```
