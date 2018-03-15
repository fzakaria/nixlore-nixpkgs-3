From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: 5.10.3 -> 5.11.3
Date: Thu, 15 Mar 2018 11:56:27 +0000
Message-ID: <37093.c373351772@nixpkgs.nixlore.dev>
In-Reply-To: <37093@nixpkgs.nixlore.dev>
References: <37093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37093#issuecomment-373351772
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37093&attempt_id=cf645fa7-c601-4290-a11a-07f4dcaa962f)

Attempted: rocksdb

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/m59sypg2jcfylzn0bzk5kw2wfpbyzw8d-rocksdb-5.11.3/lib 
patching script interpreter paths in /nix/store/m59sypg2jcfylzn0bzk5kw2wfpbyzw8d-rocksdb-5.11.3
checking for references to /tmp/nix-build-rocksdb-5.11.3.drv-0 in /nix/store/m59sypg2jcfylzn0bzk5kw2wfpbyzw8d-rocksdb-5.11.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/4bg5garsk9gsy4xf6h5fqmn69yjqjysl-rocksdb-5.11.3-static
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4bg5garsk9gsy4xf6h5fqmn69yjqjysl-rocksdb-5.11.3-static/lib 
patching script interpreter paths in /nix/store/4bg5garsk9gsy4xf6h5fqmn69yjqjysl-rocksdb-5.11.3-static
checking for references to /tmp/nix-build-rocksdb-5.11.3.drv-0 in /nix/store/4bg5garsk9gsy4xf6h5fqmn69yjqjysl-rocksdb-5.11.3-static...
/nix/store/ffkjd25xjz1dyj0p5i8042knabwn6dwi-rocksdb-5.11.3-dev
```
