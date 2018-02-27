From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iio-sensor-proxy: 2.2 -> 2.4
Date: Tue, 27 Feb 2018 03:25:28 +0000
Message-ID: <35718.c368734872@nixpkgs.nixlore.dev>
In-Reply-To: <35718@nixpkgs.nixlore.dev>
References: <35718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35718#issuecomment-368734872
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35718&attempt_id=186eb50b-9c70-4c6a-9668-5d45554782cc)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/34vy39a6b7qy32lhm6nyzi40z1c06xxj-iio-sensor-proxy-2.4
shrinking /nix/store/34vy39a6b7qy32lhm6nyzi40z1c06xxj-iio-sensor-proxy-2.4/sbin/iio-sensor-proxy
shrinking /nix/store/34vy39a6b7qy32lhm6nyzi40z1c06xxj-iio-sensor-proxy-2.4/bin/monitor-sensor
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/34vy39a6b7qy32lhm6nyzi40z1c06xxj-iio-sensor-proxy-2.4/lib  /nix/store/34vy39a6b7qy32lhm6nyzi40z1c06xxj-iio-sensor-proxy-2.4/bin  /nix/store/34vy39a6b7qy32lhm6nyzi40z1c06xxj-iio-sensor-proxy-2.4/sbin
patching script interpreter paths in /nix/store/34vy39a6b7qy32lhm6nyzi40z1c06xxj-iio-sensor-proxy-2.4
checking for references to /build in /nix/store/34vy39a6b7qy32lhm6nyzi40z1c06xxj-iio-sensor-proxy-2.4...
moving /nix/store/34vy39a6b7qy32lhm6nyzi40z1c06xxj-iio-sensor-proxy-2.4/sbin/* to /nix/store/34vy39a6b7qy32lhm6nyzi40z1c06xxj-iio-sensor-proxy-2.4/bin
/nix/store/34vy39a6b7qy32lhm6nyzi40z1c06xxj-iio-sensor-proxy-2.4
```
