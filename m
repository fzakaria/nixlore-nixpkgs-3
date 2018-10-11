From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iio-sensor-proxy: 2.4 -> 2.5
Date: Thu, 11 Oct 2018 04:28:23 +0000
Message-ID: <48195.c428816787@nixpkgs.nixlore.dev>
In-Reply-To: <48195@nixpkgs.nixlore.dev>
References: <48195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48195#issuecomment-428816787
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48195&attempt_id=ef49e4da-6b05-40c2-9847-044ec686c644)

Attempted: iio-sensor-proxy

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8ii6m9ij0161884fx04w3gkhi48hsd7h-iio-sensor-proxy-2.5
shrinking /nix/store/8ii6m9ij0161884fx04w3gkhi48hsd7h-iio-sensor-proxy-2.5/sbin/iio-sensor-proxy
shrinking /nix/store/8ii6m9ij0161884fx04w3gkhi48hsd7h-iio-sensor-proxy-2.5/bin/monitor-sensor
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8ii6m9ij0161884fx04w3gkhi48hsd7h-iio-sensor-proxy-2.5/lib  /nix/store/8ii6m9ij0161884fx04w3gkhi48hsd7h-iio-sensor-proxy-2.5/bin  /nix/store/8ii6m9ij0161884fx04w3gkhi48hsd7h-iio-sensor-proxy-2.5/sbin
patching script interpreter paths in /nix/store/8ii6m9ij0161884fx04w3gkhi48hsd7h-iio-sensor-proxy-2.5
checking for references to /build in /nix/store/8ii6m9ij0161884fx04w3gkhi48hsd7h-iio-sensor-proxy-2.5...
moving /nix/store/8ii6m9ij0161884fx04w3gkhi48hsd7h-iio-sensor-proxy-2.5/sbin/* to /nix/store/8ii6m9ij0161884fx04w3gkhi48hsd7h-iio-sensor-proxy-2.5/bin
/nix/store/8ii6m9ij0161884fx04w3gkhi48hsd7h-iio-sensor-proxy-2.5
```
