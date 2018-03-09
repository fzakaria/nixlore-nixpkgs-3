From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 1.4.14 -> 1.4.15
Date: Fri, 09 Mar 2018 09:09:21 +0000
Message-ID: <36618.c371755580@nixpkgs.nixlore.dev>
In-Reply-To: <36618@nixpkgs.nixlore.dev>
References: <36618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36618#issuecomment-371755580
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36618&attempt_id=40dc7698-db76-4855-a6c9-11336769d3c4)

Partial log (click to expand)
```
shrinking /nix/store/fjbwfif0a2xki6j8gy0bsm64bg00abzm-mosquitto-1.4.15/bin/mosquitto_pub
shrinking /nix/store/fjbwfif0a2xki6j8gy0bsm64bg00abzm-mosquitto-1.4.15/lib/libmosquittopp.so.1
shrinking /nix/store/fjbwfif0a2xki6j8gy0bsm64bg00abzm-mosquitto-1.4.15/lib/libmosquitto.so.1
gzipping man pages under /nix/store/fjbwfif0a2xki6j8gy0bsm64bg00abzm-mosquitto-1.4.15/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fjbwfif0a2xki6j8gy0bsm64bg00abzm-mosquitto-1.4.15/lib  /nix/store/fjbwfif0a2xki6j8gy0bsm64bg00abzm-mosquitto-1.4.15/bin  /nix/store/fjbwfif0a2xki6j8gy0bsm64bg00abzm-mosquitto-1.4.15/sbin
patching script interpreter paths in /nix/store/fjbwfif0a2xki6j8gy0bsm64bg00abzm-mosquitto-1.4.15
checking for references to /build in /nix/store/fjbwfif0a2xki6j8gy0bsm64bg00abzm-mosquitto-1.4.15...
moving /nix/store/fjbwfif0a2xki6j8gy0bsm64bg00abzm-mosquitto-1.4.15/sbin/* to /nix/store/fjbwfif0a2xki6j8gy0bsm64bg00abzm-mosquitto-1.4.15/bin
/nix/store/fjbwfif0a2xki6j8gy0bsm64bg00abzm-mosquitto-1.4.15
```
