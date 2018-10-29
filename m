From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.aioprocessing: init at 1.0.1
Date: Mon, 29 Oct 2018 11:17:44 +0000
Message-ID: <49170.c433874074@nixpkgs.nixlore.dev>
In-Reply-To: <49170@nixpkgs.nixlore.dev>
References: <49170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49170#issuecomment-433874074
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49170&attempt_id=475de2e1-873c-4e47-9096-9b41b5cd3624)

Attempted: python3.pkgs.aioprocessing

The following builds were skipped because they don't evaluate on x86_64-darwin: python2.pkgs.aioprocessing

Partial log (click to expand)
```
/private/tmp/nix-build-python3.6-aioprocessing-1.0.1.drv-0/aioprocessing-1.0.1/dist /private/tmp/nix-build-python3.6-aioprocessing-1.0.1.drv-0/aioprocessing-1.0.1
Processing ./aioprocessing-1.0.1-py3-none-any.whl
Installing collected packages: aioprocessing
Successfully installed aioprocessing-1.0.1
/private/tmp/nix-build-python3.6-aioprocessing-1.0.1.drv-0/aioprocessing-1.0.1
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3j15r1zgyzaw41p2axx8hd9vjw02j1ay-python3.6-aioprocessing-1.0.1/lib
patching script interpreter paths in /nix/store/3j15r1zgyzaw41p2axx8hd9vjw02j1ay-python3.6-aioprocessing-1.0.1
/nix/store/3j15r1zgyzaw41p2axx8hd9vjw02j1ay-python3.6-aioprocessing-1.0.1
```
