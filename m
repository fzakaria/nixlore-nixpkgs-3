From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openorienteering-mapper: 0.8.1.2 -> 0.8.2
Date: Fri, 24 Aug 2018 08:14:42 +0000
Message-ID: <45552.c415687207@nixpkgs.nixlore.dev>
In-Reply-To: <45552@nixpkgs.nixlore.dev>
References: <45552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45552#issuecomment-415687207
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45552&attempt_id=d058d9e6-860e-43dc-bdea-c4b76c69f2e0)

Attempted: openorienteering-mapper

Partial log (click to expand)
```
 DFputelement(DF * dfile, uint16 tag, uint16 ref, char *ptr, int32 len)
                                                             ^~~~~
                                                             int
/build/hdf-4.2.14/hdf/src/hfile.h:503:15: error: unknown type name 'intn'
     HDFLIBAPI intn HP_write
               ^~~~
building of '/nix/store/ygd6cxz0r7pqd0xab301d2rn20mf06lq-hdf-4.2.14.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/b75sp0v9g1azna8044knkf3x12p93w6h-gdal-2.3.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wc6ns9hxkmnbqkdhby3w9pr20pbfymxz-OpenOrienteering-Mapper-0.8.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/wc6ns9hxkmnbqkdhby3w9pr20pbfymxz-OpenOrienteering-Mapper-0.8.2.drv' failed
```
