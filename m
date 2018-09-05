From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmapshack: 1.11.1 -> 1.12.0
Date: Wed, 05 Sep 2018 03:57:42 +0000
Message-ID: <46084.c418591785@nixpkgs.nixlore.dev>
In-Reply-To: <46084@nixpkgs.nixlore.dev>
References: <46084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46084#issuecomment-418591785
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46084&attempt_id=0348f911-cd94-4f3c-afde-076f915a8525)

Attempted: qmapshack

Partial log (click to expand)
```
       ^~~~~
/build/hdf-4.2.14/hdf/src/hdatainfo.h:42:4: error: unknown type name 'int32'; did you mean 'int'?
    int32 *chk_coord, uintn start_block, uintn info_count,
    ^~~~~
    int
/build/hdf-4.2.14/hdf/src/hfile.h:286:7: error: unknown type name 'intn'
building of '/nix/store/k2n0n7sfk1cz5qjj80adqx82sr67frm3-hdf-4.2.14.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/6crj09pvjs4qlmaki552jwq2xb86z5jh-gdal-2.3.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mckcmr16pixjjd19na9vhb1q15hvvj5w-qmapshack-1.12.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/mckcmr16pixjjd19na9vhb1q15hvvj5w-qmapshack-1.12.0.drv' failed
```
