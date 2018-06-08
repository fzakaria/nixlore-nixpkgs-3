From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] [WIP/RFC] make-derivation: default name if pname and version are both set
Date: Fri, 08 Jun 2018 13:49:25 +0000
Message-ID: <41627.c395766465@nixpkgs.nixlore.dev>
In-Reply-To: <41627@nixpkgs.nixlore.dev>
References: <41627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41627#issuecomment-395766465
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41627&attempt_id=d6faf6db-d3fc-4fe6-923c-af027e0ee25a)

Attempted: ibus

Partial log (click to expand)
```
head: write error: Broken pipe
checking for references to /build in /nix/store/mc25k6xxy1wxz0p630fwglrmi4ri788r-vala-0.38.9...
shrinking RPATHs of ELF executables and libraries in /nix/store/l75gy3lykywjjzs76gzmasa65cr29f3l-vala-0.38.9-devdoc
strip is /nix/store/3ki967c3ij4zi1q9ycc3g1vfwr608nrb-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/l75gy3lykywjjzs76gzmasa65cr29f3l-vala-0.38.9-devdoc
checking for references to /build in /nix/store/l75gy3lykywjjzs76gzmasa65cr29f3l-vala-0.38.9-devdoc...
cannot build derivation '/nix/store/mnk1w6513fp3l0pxkcp1fci7nck96kd9-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xkxygk167rq52xdgxqlrligsjpw0rrfv-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8cb2gdbazbwa6a0spqc0i7n6p9d69wnp-ibus-1.5.17.drv': 1 dependencies couldn't be built
error: build of '/nix/store/8cb2gdbazbwa6a0spqc0i7n6p9d69wnp-ibus-1.5.17.drv' failed
```
