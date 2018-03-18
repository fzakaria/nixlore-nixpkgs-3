From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwup: 0.18.1 -> 1.0.0
Date: Sun, 18 Mar 2018 05:49:19 +0000
Message-ID: <37299.c373974758@nixpkgs.nixlore.dev>
In-Reply-To: <37299@nixpkgs.nixlore.dev>
References: <37299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37299#issuecomment-373974758
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37299&attempt_id=d014f7eb-2e90-47d3-8224-6b7bb2c2ccee)

Attempted: fwup

Partial log (click to expand)
```
make[2]: Entering directory '/private/tmp/nix-build-fwup-1.0.0.drv-0/source'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-fwup-1.0.0.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-fwup-1.0.0.drv-0/source'
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qj4viva85psa5x5vi8qbjgy33f5zz233-fwup-1.0.0/bin
patching script interpreter paths in /nix/store/qj4viva85psa5x5vi8qbjgy33f5zz233-fwup-1.0.0
/nix/store/qj4viva85psa5x5vi8qbjgy33f5zz233-fwup-1.0.0
```
