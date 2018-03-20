From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcap_ng: 0.7.8 -> 0.7.9
Date: Tue, 20 Mar 2018 17:55:46 +0000
Message-ID: <37470.c374696095@nixpkgs.nixlore.dev>
In-Reply-To: <37470@nixpkgs.nixlore.dev>
References: <37470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37470#issuecomment-374696095
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37470&attempt_id=a2deff3e-871d-48cc-8d5e-abb4cb1b2502)

Attempted: libcap_ng

Partial log (click to expand)
```
shrinking /nix/store/gbg847vxvifvj4a9ha4k2kkcrk0g07iz-libcap-ng-0.7.9/bin/filecap
shrinking /nix/store/gbg847vxvifvj4a9ha4k2kkcrk0g07iz-libcap-ng-0.7.9/bin/netcap
shrinking /nix/store/gbg847vxvifvj4a9ha4k2kkcrk0g07iz-libcap-ng-0.7.9/bin/pscap
shrinking /nix/store/gbg847vxvifvj4a9ha4k2kkcrk0g07iz-libcap-ng-0.7.9/lib/libcap-ng.so.0.0.0
gzipping man pages under /nix/store/gbg847vxvifvj4a9ha4k2kkcrk0g07iz-libcap-ng-0.7.9/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gbg847vxvifvj4a9ha4k2kkcrk0g07iz-libcap-ng-0.7.9/lib  /nix/store/gbg847vxvifvj4a9ha4k2kkcrk0g07iz-libcap-ng-0.7.9/bin
patching script interpreter paths in /nix/store/gbg847vxvifvj4a9ha4k2kkcrk0g07iz-libcap-ng-0.7.9
checking for references to /build in /nix/store/gbg847vxvifvj4a9ha4k2kkcrk0g07iz-libcap-ng-0.7.9...
/nix/store/gbg847vxvifvj4a9ha4k2kkcrk0g07iz-libcap-ng-0.7.9
```
