From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] SAGA, SAGA LTS release, dependencies and QGIS SAGA plugin
Date: Wed, 15 Aug 2018 09:03:30 +0000
Message-ID: <39125.c413138092@nixpkgs.nixlore.dev>
In-Reply-To: <39125@nixpkgs.nixlore.dev>
References: <39125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39125#issuecomment-413138092
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39125&attempt_id=bc8c34a7-c82f-42d6-b610-21906d2d220c)

Attempted: libharu, libiodbc, saga, saga_2_3_2, vigra

Partial log (click to expand)
```
/nix/store/jw32axi46fq13w4hcprnfl2zvq4f8yk4-saga-6.3.0/lib/saga/libta_channels.dylib: fixing dylib
/nix/store/jw32axi46fq13w4hcprnfl2zvq4f8yk4-saga-6.3.0/lib/saga/libshapes_tools.dylib: fixing dylib
/nix/store/jw32axi46fq13w4hcprnfl2zvq4f8yk4-saga-6.3.0/lib/saga/libgrid_gridding.dylib: fixing dylib
/nix/store/jw32axi46fq13w4hcprnfl2zvq4f8yk4-saga-6.3.0/lib/saga/libshapes_points.dylib: fixing dylib
/nix/store/jw32axi46fq13w4hcprnfl2zvq4f8yk4-saga-6.3.0/lib/libsaga_api-6.3.0.dylib: fixing dylib
/nix/store/ca35rhwpn1baswwfxk41bwcn7isikwyd-libharu-2.3.0
/nix/store/xmf3ag5ha7vcqqckqnrk7s0iw4mhb13f-libiodbc-3.52.12
/nix/store/jw32axi46fq13w4hcprnfl2zvq4f8yk4-saga-6.3.0
/nix/store/y3rhgh7fk49wxz9ndyqljn8j96xxni9z-saga-2.3.2
/nix/store/mkbid7062a29lax39bxsps6xi50rzd0r-vigra-1.11.1
```
