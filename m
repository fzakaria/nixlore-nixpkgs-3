From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgis: 2.4.4 -> 2.4.5
Date: Thu, 20 Sep 2018 14:57:27 +0000
Message-ID: <46979.c423215282@nixpkgs.nixlore.dev>
In-Reply-To: <46979@nixpkgs.nixlore.dev>
References: <46979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46979#issuecomment-423215282
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46979&attempt_id=2e929a2b-3f68-400b-815e-a113955de6b0)

Attempted: postgis

Partial log (click to expand)
```
                                         ^~~~~
                                         int
/build/hdf-4.2.14/hdf/src/dfkswap.c:144:9: error: unknown type name 'VOIDP'
 DFKsb4b(VOIDP s, VOIDP d, uint32 num_elm, uint32 source_stride,
         ^~~~~
/build/hdf-4.2.14/hdf/src/dfunjpeg.c:58:66: error: unknown type name 'int32'; did you mean 'int'?
building of '/nix/store/k2n0n7sfk1cz5qjj80adqx82sr67frm3-hdf-4.2.14.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/6crj09pvjs4qlmaki552jwq2xb86z5jh-gdal-2.3.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/awac21qzys9prszzw9m4sy8a4qd5hw3a-postgis-2.4.5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/awac21qzys9prszzw9m4sy8a4qd5hw3a-postgis-2.4.5.drv' failed
```
