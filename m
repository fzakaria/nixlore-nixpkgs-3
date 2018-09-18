From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-json-exporter: 2016-09-13 -> 2017-10-06, add bool support
Date: Tue, 18 Sep 2018 14:32:30 +0000
Message-ID: <46835.c422417566@nixpkgs.nixlore.dev>
In-Reply-To: <46835@nixpkgs.nixlore.dev>
References: <46835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46835#issuecomment-422417566
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46835&attempt_id=331b3c3f-c4c2-4c29-af5e-d247d42526c6)

Attempted: prometheus-json-exporter

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f8pka4d4bmvnbslrp4cjs44mpbfnagpw-prometheus-json-exporter-unstable-2017-10-06-bin
shrinking /nix/store/f8pka4d4bmvnbslrp4cjs44mpbfnagpw-prometheus-json-exporter-unstable-2017-10-06-bin/bin/prometheus-json-exporter
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f8pka4d4bmvnbslrp4cjs44mpbfnagpw-prometheus-json-exporter-unstable-2017-10-06-bin/bin
patching script interpreter paths in /nix/store/f8pka4d4bmvnbslrp4cjs44mpbfnagpw-prometheus-json-exporter-unstable-2017-10-06-bin
checking for references to /build in /nix/store/f8pka4d4bmvnbslrp4cjs44mpbfnagpw-prometheus-json-exporter-unstable-2017-10-06-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/f8pka4d4bmvnbslrp4cjs44mpbfnagpw-prometheus-json-exporter-unstable-2017-10-06-bin
```
