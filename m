From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb: 1.4.1 -> 1.6.3
Date: Sat, 22 Sep 2018 22:34:25 +0000
Message-ID: <47186.c423778138@nixpkgs.nixlore.dev>
In-Reply-To: <47186@nixpkgs.nixlore.dev>
References: <47186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47186#issuecomment-423778138
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47186&attempt_id=1f399c82-306f-470a-a096-8b4da852f5af)

Attempted: influxdb

Partial log (click to expand)
```
shrinking /nix/store/b2a0zzch00a7rbi2xqrcdhq7sv0mpid2-influxdb-1.6.3-bin/bin/influxd
shrinking /nix/store/b2a0zzch00a7rbi2xqrcdhq7sv0mpid2-influxdb-1.6.3-bin/bin/store
shrinking /nix/store/b2a0zzch00a7rbi2xqrcdhq7sv0mpid2-influxdb-1.6.3-bin/bin/influx_tsm
shrinking /nix/store/b2a0zzch00a7rbi2xqrcdhq7sv0mpid2-influxdb-1.6.3-bin/bin/influx_stress
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b2a0zzch00a7rbi2xqrcdhq7sv0mpid2-influxdb-1.6.3-bin/bin
patching script interpreter paths in /nix/store/b2a0zzch00a7rbi2xqrcdhq7sv0mpid2-influxdb-1.6.3-bin
checking for references to /build in /nix/store/b2a0zzch00a7rbi2xqrcdhq7sv0mpid2-influxdb-1.6.3-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/b2a0zzch00a7rbi2xqrcdhq7sv0mpid2-influxdb-1.6.3-bin
```
