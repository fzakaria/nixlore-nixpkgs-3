From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.drmaa: init at 0.7.9
Date: Tue, 27 Nov 2018 04:55:00 +0000
Message-ID: <50900.c441912485@nixpkgs.nixlore.dev>
In-Reply-To: <50900@nixpkgs.nixlore.dev>
References: <50900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50900#issuecomment-441912485
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50900&attempt_id=38b06c41-5bb5-4e58-ba47-ff40360b1ed0)

Attempted: snakemake

Partial log (click to expand)
```
             ^~~~~~~~~~~~~
             curexc_traceback
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3czskr88g0zda1rkk6q8wjd885bivq7n-python3.7-drmaa-0.7.9/lib
patching script interpreter paths in /nix/store/3czskr88g0zda1rkk6q8wjd885bivq7n-python3.7-drmaa-0.7.9
checking for references to /build in /nix/store/3czskr88g0zda1rkk6q8wjd885bivq7n-python3.7-drmaa-0.7.9...
error: command 'gcc' failed with exit status 1
builder for '/nix/store/vdpf9gfbk8yvgbc454cykmjs7p37yy8a-python3.7-datrie-0.7.1.drv' failed with exit code 1
cannot build derivation '/nix/store/04gl8j59ipxfjdd3xqkisqncyjjjmxsw-python3.7-snakemake-5.2.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/04gl8j59ipxfjdd3xqkisqncyjjjmxsw-python3.7-snakemake-5.2.2.drv' failed
```
