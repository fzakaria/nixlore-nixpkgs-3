From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: 3.6.2 -> 3.6.3
Date: Thu, 09 Aug 2018 00:28:00 +0000
Message-ID: <44781.c411597492@nixpkgs.nixlore.dev>
In-Reply-To: <44781@nixpkgs.nixlore.dev>
References: <44781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44781#issuecomment-411597492
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44781&attempt_id=ba5521b2-6ab7-485d-a6be-49d4a04f41b3)

Attempted: geos

Partial log (click to expand)
```
make[3]: Nothing to be done for 'install-exec-am'.
make[3]: Nothing to be done for 'install-data-am'.
make[3]: Leaving directory '/private/tmp/nix-build-geos-3.6.3.drv-0/geos-3.6.3'
make[2]: Leaving directory '/private/tmp/nix-build-geos-3.6.3.drv-0/geos-3.6.3'
make[1]: Leaving directory '/private/tmp/nix-build-geos-3.6.3.drv-0/geos-3.6.3'
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/92vy6g0bvda2j6ycml67y1iah4bxszgw-geos-3.6.3/lib  /nix/store/92vy6g0bvda2j6ycml67y1iah4bxszgw-geos-3.6.3/bin
patching script interpreter paths in /nix/store/92vy6g0bvda2j6ycml67y1iah4bxszgw-geos-3.6.3
/nix/store/92vy6g0bvda2j6ycml67y1iah4bxszgw-geos-3.6.3/bin/geos-config: interpreter directive changed from "/bin/sh" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/sh"
```
