From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.drmaa: init at 0.7.9
Date: Thu, 29 Nov 2018 20:54:06 +0000
Message-ID: <50900.c442989348@nixpkgs.nixlore.dev>
In-Reply-To: <50900@nixpkgs.nixlore.dev>
References: <50900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50900#issuecomment-442989348
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50900&attempt_id=c57d291d-90f8-486c-a4a5-d581862a876c)

Attempted: libcondordrmaa, snakemake

Partial log (click to expand)
```
Successfully installed drmaa-0.7.9
/build/drmaa-0.7.9
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3czskr88g0zda1rkk6q8wjd885bivq7n-python3.7-drmaa-0.7.9
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3czskr88g0zda1rkk6q8wjd885bivq7n-python3.7-drmaa-0.7.9/lib
patching script interpreter paths in /nix/store/3czskr88g0zda1rkk6q8wjd885bivq7n-python3.7-drmaa-0.7.9
checking for references to /build in /nix/store/3czskr88g0zda1rkk6q8wjd885bivq7n-python3.7-drmaa-0.7.9...
cannot build derivation '/nix/store/04gl8j59ipxfjdd3xqkisqncyjjjmxsw-python3.7-snakemake-5.2.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/04gl8j59ipxfjdd3xqkisqncyjjjmxsw-python3.7-snakemake-5.2.2.drv' failed
```
