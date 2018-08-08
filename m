From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sord: 0.16.0 -> 0.16.2
Date: Wed, 08 Aug 2018 13:26:40 +0000
Message-ID: <44690.c411404510@nixpkgs.nixlore.dev>
In-Reply-To: <44690@nixpkgs.nixlore.dev>
References: <44690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44690#issuecomment-411404510
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44690&attempt_id=978d0a7a-659a-4156-95a3-3b3b0bfc0384)

Attempted: sord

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
