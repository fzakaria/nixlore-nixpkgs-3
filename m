From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: use split outputs
Date: Sun, 11 Mar 2018 15:50:46 +0000
Message-ID: <36809.c372125413@nixpkgs.nixlore.dev>
In-Reply-To: <36809@nixpkgs.nixlore.dev>
References: <36809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36809#issuecomment-372125413
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36809&attempt_id=5f65d613-ec63-43ba-8f7d-c9c4b0e25687)

Attempted: rocksdb

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/72j72r4fg46rk2004kxks93cjzljk6yn-rocksdb-5.10.3/lib
patching script interpreter paths in /nix/store/72j72r4fg46rk2004kxks93cjzljk6yn-rocksdb-5.10.3
checking for references to /build in /nix/store/72j72r4fg46rk2004kxks93cjzljk6yn-rocksdb-5.10.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/h00zdw96304gh8kjcikd9c76gran7w2d-rocksdb-5.10.3-static
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/h00zdw96304gh8kjcikd9c76gran7w2d-rocksdb-5.10.3-static/lib
patching script interpreter paths in /nix/store/h00zdw96304gh8kjcikd9c76gran7w2d-rocksdb-5.10.3-static
checking for references to /build in /nix/store/h00zdw96304gh8kjcikd9c76gran7w2d-rocksdb-5.10.3-static...
/nix/store/5vi4vaz0516jy1p7c5qjsb2mp1ggm1sr-rocksdb-5.10.3-dev
```
