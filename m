From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker_compose: 1.22.0 -> 1.23.1
Date: Sat, 10 Nov 2018 06:55:57 +0000
Message-ID: <50134.c437563469@nixpkgs.nixlore.dev>
In-Reply-To: <50134@nixpkgs.nixlore.dev>
References: <50134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50134#issuecomment-437563469
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50134&attempt_id=97e6e768-e864-49b0-a7bc-7612109fce46)

Attempted: docker_compose

Partial log (click to expand)
```
  The script docker-compose is installed in '/nix/store/k4wxwvkwx845x7iqjp29ib40cl7b6cri-docker-compose-1.23.1/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed docker-compose-1.23.1
/private/tmp/nix-build-docker-compose-1.23.1.drv-0/docker-compose-1.23.1
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/k4wxwvkwx845x7iqjp29ib40cl7b6cri-docker-compose-1.23.1/lib  /nix/store/k4wxwvkwx845x7iqjp29ib40cl7b6cri-docker-compose-1.23.1/bin
patching script interpreter paths in /nix/store/k4wxwvkwx845x7iqjp29ib40cl7b6cri-docker-compose-1.23.1
wrapping `/nix/store/k4wxwvkwx845x7iqjp29ib40cl7b6cri-docker-compose-1.23.1/bin/docker-compose'...
/nix/store/k4wxwvkwx845x7iqjp29ib40cl7b6cri-docker-compose-1.23.1
```
