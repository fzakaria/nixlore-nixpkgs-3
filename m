From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencascade: 0.17.2 -> 0.18.3
Date: Mon, 19 Nov 2018 04:41:38 +0000
Message-ID: <50667.c439769937@nixpkgs.nixlore.dev>
In-Reply-To: <50667@nixpkgs.nixlore.dev>
References: <50667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50667#issuecomment-439769937
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50667&attempt_id=3c145fd4-fceb-4c63-9741-d52621dced96)

Attempted: opencascade

Partial log (click to expand)
```
shrinking /nix/store/hldvv0q59sr11vs5zaxjnqc9xxcak8rm-opencascade-oce-0.18.3/lib/libTKGeomBase.so.11.0.0
shrinking /nix/store/hldvv0q59sr11vs5zaxjnqc9xxcak8rm-opencascade-oce-0.18.3/lib/libTKG3d.so.11.0.0
shrinking /nix/store/hldvv0q59sr11vs5zaxjnqc9xxcak8rm-opencascade-oce-0.18.3/lib/libTKG2d.so.11.0.0
shrinking /nix/store/hldvv0q59sr11vs5zaxjnqc9xxcak8rm-opencascade-oce-0.18.3/lib/libTKMath.so.11.0.0
shrinking /nix/store/hldvv0q59sr11vs5zaxjnqc9xxcak8rm-opencascade-oce-0.18.3/lib/libTKernel.so.11.0.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hldvv0q59sr11vs5zaxjnqc9xxcak8rm-opencascade-oce-0.18.3/lib
patching script interpreter paths in /nix/store/hldvv0q59sr11vs5zaxjnqc9xxcak8rm-opencascade-oce-0.18.3
checking for references to /build in /nix/store/hldvv0q59sr11vs5zaxjnqc9xxcak8rm-opencascade-oce-0.18.3...
/nix/store/hldvv0q59sr11vs5zaxjnqc9xxcak8rm-opencascade-oce-0.18.3
```
