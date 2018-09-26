From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmolcas: 20180529 -> 18.09
Date: Wed, 26 Sep 2018 21:34:01 +0000
Message-ID: <47410.c424877362@nixpkgs.nixlore.dev>
In-Reply-To: <47410@nixpkgs.nixlore.dev>
References: <47410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47410#issuecomment-424877362
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47410&attempt_id=2e70d43d-cf04-4960-92f3-1fce57021a33)

Attempted: openmolcas

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/40506jspz4zgx3sj682vx2va0y3c91fh-openmolcas-18.09/lib  /nix/store/40506jspz4zgx3sj682vx2va0y3c91fh-openmolcas-18.09/bin  /nix/store/40506jspz4zgx3sj682vx2va0y3c91fh-openmolcas-18.09/sbin
patching script interpreter paths in /nix/store/40506jspz4zgx3sj682vx2va0y3c91fh-openmolcas-18.09
/nix/store/40506jspz4zgx3sj682vx2va0y3c91fh-openmolcas-18.09/sbin/help_doc: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/704a40hhnh58rsyykx03145rzdhn26zh-python3-3.6.6-env/bin/python3"
/nix/store/40506jspz4zgx3sj682vx2va0y3c91fh-openmolcas-18.09/sbin/help_basis: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/704a40hhnh58rsyykx03145rzdhn26zh-python3-3.6.6-env/bin/python3"
checking for references to /build in /nix/store/40506jspz4zgx3sj682vx2va0y3c91fh-openmolcas-18.09...
moving /nix/store/40506jspz4zgx3sj682vx2va0y3c91fh-openmolcas-18.09/sbin/* to /nix/store/40506jspz4zgx3sj682vx2va0y3c91fh-openmolcas-18.09/bin
patching script interpreter paths in /nix/store/40506jspz4zgx3sj682vx2va0y3c91fh-openmolcas-18.09/bin
/nix/store/40506jspz4zgx3sj682vx2va0y3c91fh-openmolcas-18.09/bin/pymolcas: interpreter directive changed from "/usr/bin/env python" to "/nix/store/704a40hhnh58rsyykx03145rzdhn26zh-python3-3.6.6-env/bin/python"
/nix/store/40506jspz4zgx3sj682vx2va0y3c91fh-openmolcas-18.09
```
