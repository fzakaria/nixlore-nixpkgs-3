From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] serd: 0.28.0 -> 0.30.0
Date: Wed, 08 Aug 2018 13:23:43 +0000
Message-ID: <44687.c411403580@nixpkgs.nixlore.dev>
In-Reply-To: <44687@nixpkgs.nixlore.dev>
References: <44687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44687#issuecomment-411403580
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44687&attempt_id=87daee92-0b3f-4c41-b3bd-60d3f8e6dcf4)

Attempted: serd

Partial log (click to expand)
```
tar: binutils-2.30/include/aout/host.h: Cannot write: No space left on device
tar: binutils-2.30/include/gcc-c-fe.def: Cannot write: No space left on device
tar: binutils-2.30/include/oasys.h: Cannot write: No space left on device
tar: binutils-2.30/depcomp: Cannot write: No space left on device
tar: binutils-2.30/config.guess: Cannot write: No space left on device
tar: binutils-2.30/ltmain.sh: Cannot write: No space left on device
tar: binutils-2.30/ltsugar.m4: Cannot write: No space left on device
tar: Exiting with failure status due to previous errors
do not know how to unpack source archive /nix/store/16bz7vzc97nsxrrrwi22fk3w31znd6zr-binutils-2.30.tar.bz2
error: unexpected end-of-file
```
