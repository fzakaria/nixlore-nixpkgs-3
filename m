From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb: 1.4.1 -> 1.6.3
Date: Sat, 22 Sep 2018 22:37:26 +0000
Message-ID: <47186.c423778286@nixpkgs.nixlore.dev>
In-Reply-To: <47186@nixpkgs.nixlore.dev>
References: <47186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47186#issuecomment-423778286
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47186&attempt_id=d189fc9f-748c-4203-a685-88a6902cbb49)

Attempted: influxdb

Partial log (click to expand)
```
shrinking /nix/store/rp32456slbx712x9480166p72qg75fq9-influxdb-1.6.3-bin/bin/influxd
shrinking /nix/store/rp32456slbx712x9480166p72qg75fq9-influxdb-1.6.3-bin/bin/influx
shrinking /nix/store/rp32456slbx712x9480166p72qg75fq9-influxdb-1.6.3-bin/bin/influx_inspect
shrinking /nix/store/rp32456slbx712x9480166p72qg75fq9-influxdb-1.6.3-bin/bin/influx_tsm
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rp32456slbx712x9480166p72qg75fq9-influxdb-1.6.3-bin/bin
patching script interpreter paths in /nix/store/rp32456slbx712x9480166p72qg75fq9-influxdb-1.6.3-bin
checking for references to /build in /nix/store/rp32456slbx712x9480166p72qg75fq9-influxdb-1.6.3-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/rp32456slbx712x9480166p72qg75fq9-influxdb-1.6.3-bin
```
