From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 2.3.1 -> 2.3.2
Date: Sun, 30 Sep 2018 20:30:18 +0000
Message-ID: <47565.c425749604@nixpkgs.nixlore.dev>
In-Reply-To: <47565@nixpkgs.nixlore.dev>
References: <47565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47565#issuecomment-425749604
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47565&attempt_id=92490703-d9fb-4b0a-b587-a3cc1c9054df)

Attempted: gdal

Partial log (click to expand)
```
shrinking /nix/store/pl97yxm6rgpispzm3kmifa35y4gwza8q-gdal-2.3.2/bin/gdalbuildvrt
shrinking /nix/store/pl97yxm6rgpispzm3kmifa35y4gwza8q-gdal-2.3.2/bin/gdalsrsinfo
shrinking /nix/store/pl97yxm6rgpispzm3kmifa35y4gwza8q-gdal-2.3.2/bin/testepsg
shrinking /nix/store/pl97yxm6rgpispzm3kmifa35y4gwza8q-gdal-2.3.2/bin/gdalmanage
shrinking /nix/store/pl97yxm6rgpispzm3kmifa35y4gwza8q-gdal-2.3.2/bin/gdalserver
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pl97yxm6rgpispzm3kmifa35y4gwza8q-gdal-2.3.2/lib  /nix/store/pl97yxm6rgpispzm3kmifa35y4gwza8q-gdal-2.3.2/bin
patching script interpreter paths in /nix/store/pl97yxm6rgpispzm3kmifa35y4gwza8q-gdal-2.3.2
/nix/store/pl97yxm6rgpispzm3kmifa35y4gwza8q-gdal-2.3.2/bin/gdal-config: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/pl97yxm6rgpispzm3kmifa35y4gwza8q-gdal-2.3.2...
```
