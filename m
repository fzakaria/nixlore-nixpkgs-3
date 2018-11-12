From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: enable websockets support
Date: Mon, 12 Nov 2018 08:02:53 +0000
Message-ID: <50258.c437789710@nixpkgs.nixlore.dev>
In-Reply-To: <50258@nixpkgs.nixlore.dev>
References: <50258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50258#issuecomment-437789710
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50258&attempt_id=e0202dcd-21a5-4e0e-8ec2-d7ebdcf67976)

Attempted: mosquitto

Partial log (click to expand)
```
shrinking /nix/store/x0f5mmqly0dydgzbsiz5s8lwg3c7f8iw-mosquitto-1.5.3/bin/mosquitto_pub
shrinking /nix/store/x0f5mmqly0dydgzbsiz5s8lwg3c7f8iw-mosquitto-1.5.3/lib/libmosquittopp.so.1.5.3
shrinking /nix/store/x0f5mmqly0dydgzbsiz5s8lwg3c7f8iw-mosquitto-1.5.3/lib/libmosquitto.so.1.5.3
gzipping man pages under /nix/store/x0f5mmqly0dydgzbsiz5s8lwg3c7f8iw-mosquitto-1.5.3/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x0f5mmqly0dydgzbsiz5s8lwg3c7f8iw-mosquitto-1.5.3/lib  /nix/store/x0f5mmqly0dydgzbsiz5s8lwg3c7f8iw-mosquitto-1.5.3/bin  /nix/store/x0f5mmqly0dydgzbsiz5s8lwg3c7f8iw-mosquitto-1.5.3/sbin
patching script interpreter paths in /nix/store/x0f5mmqly0dydgzbsiz5s8lwg3c7f8iw-mosquitto-1.5.3
checking for references to /build in /nix/store/x0f5mmqly0dydgzbsiz5s8lwg3c7f8iw-mosquitto-1.5.3...
moving /nix/store/x0f5mmqly0dydgzbsiz5s8lwg3c7f8iw-mosquitto-1.5.3/sbin/* to /nix/store/x0f5mmqly0dydgzbsiz5s8lwg3c7f8iw-mosquitto-1.5.3/bin
/nix/store/x0f5mmqly0dydgzbsiz5s8lwg3c7f8iw-mosquitto-1.5.3
```
