From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-compose: rename from docker_compose, python3 by default
Date: Sat, 10 Nov 2018 14:41:01 +0000
Message-ID: <50176.c437588443@nixpkgs.nixlore.dev>
In-Reply-To: <50176@nixpkgs.nixlore.dev>
References: <50176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50176#issuecomment-437588443
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50176&attempt_id=e3cd0c0b-ec79-41b8-89e5-c8fba75ec68b)

Attempted: docker-compose

Partial log (click to expand)
```
  The script docker-compose is installed in '/nix/store/riq0xfgp1mxv34ajb4j0n1wsykyvhy6j-docker-compose-1.23.1/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed docker-compose-1.23.1
/private/tmp/nix-build-docker-compose-1.23.1.drv-0/docker-compose-1.23.1
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/riq0xfgp1mxv34ajb4j0n1wsykyvhy6j-docker-compose-1.23.1/lib  /nix/store/riq0xfgp1mxv34ajb4j0n1wsykyvhy6j-docker-compose-1.23.1/bin
patching script interpreter paths in /nix/store/riq0xfgp1mxv34ajb4j0n1wsykyvhy6j-docker-compose-1.23.1
wrapping `/nix/store/riq0xfgp1mxv34ajb4j0n1wsykyvhy6j-docker-compose-1.23.1/bin/docker-compose'...
/nix/store/riq0xfgp1mxv34ajb4j0n1wsykyvhy6j-docker-compose-1.23.1
```
