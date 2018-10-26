From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] mosquitto: 1.4.15 -> 1.5.3
Date: Fri, 26 Oct 2018 20:13:38 +0000
Message-ID: <49186.c433529913@nixpkgs.nixlore.dev>
In-Reply-To: <49186@nixpkgs.nixlore.dev>
References: <49186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49186#issuecomment-433529913
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49186&attempt_id=1d502851-7aef-41c9-97f6-f508dbc1ae45)

Attempted: mosquitto

Partial log (click to expand)
```
shrinking /nix/store/md0yy79xhvsjj9grjn5gvrsh2fwd7qv6-mosquitto-1.5.3/bin/mosquitto_pub
shrinking /nix/store/md0yy79xhvsjj9grjn5gvrsh2fwd7qv6-mosquitto-1.5.3/lib/libmosquittopp.so.1.5.3
shrinking /nix/store/md0yy79xhvsjj9grjn5gvrsh2fwd7qv6-mosquitto-1.5.3/lib/libmosquitto.so.1.5.3
gzipping man pages under /nix/store/md0yy79xhvsjj9grjn5gvrsh2fwd7qv6-mosquitto-1.5.3/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/md0yy79xhvsjj9grjn5gvrsh2fwd7qv6-mosquitto-1.5.3/lib  /nix/store/md0yy79xhvsjj9grjn5gvrsh2fwd7qv6-mosquitto-1.5.3/bin  /nix/store/md0yy79xhvsjj9grjn5gvrsh2fwd7qv6-mosquitto-1.5.3/sbin
patching script interpreter paths in /nix/store/md0yy79xhvsjj9grjn5gvrsh2fwd7qv6-mosquitto-1.5.3
checking for references to /build in /nix/store/md0yy79xhvsjj9grjn5gvrsh2fwd7qv6-mosquitto-1.5.3...
moving /nix/store/md0yy79xhvsjj9grjn5gvrsh2fwd7qv6-mosquitto-1.5.3/sbin/* to /nix/store/md0yy79xhvsjj9grjn5gvrsh2fwd7qv6-mosquitto-1.5.3/bin
/nix/store/md0yy79xhvsjj9grjn5gvrsh2fwd7qv6-mosquitto-1.5.3
```
