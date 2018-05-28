From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boogie: enable usage as a vim plugin
Date: Mon, 28 May 2018 20:04:32 +0000
Message-ID: <40612.c392595592@nixpkgs.nixlore.dev>
In-Reply-To: <40612@nixpkgs.nixlore.dev>
References: <40612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40612#issuecomment-392595592
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40612&attempt_id=ade8f6a0-be4e-4769-b452-1835a08affd2)

Attempted: boogie

Partial log (click to expand)
```
tar: mono-5.8.0.108/external/corefx/cross/arm64/sources.list.wily: Cannot open: No such file or directory
tar: mono-5.8.0.108/external: Cannot mkdir: No space left on device
tar: mono-5.8.0.108/external/corefx/cross/arm64/toolchain.cmake: Cannot open: No such file or directory
tar: Exiting with failure status due to previous errors
do not know how to unpack source archive /nix/store/gngxpm6kak70i5wx917v7m71xn4dn9lq-mono-5.8.0.108.tar.bz2
builder for '/nix/store/v2qackda44c3mc3mh3mbslcm0asya2c3-mono-5.8.0.108.drv' failed with exit code 1
cannot build derivation '/nix/store/kn2j3wpj8yvspsixqag4hairicxvwg34-dotnetbuildhelpers.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r1vlnm6hq7aasqfglx4d88carvbcnxrz-NUnit.Runners-2.6.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/41j41cwy0n13y94vzc97vpp7ajm4ksph-Boogie-unstable-2017-01-03.drv': 4 dependencies couldn't be built
error: build of '/nix/store/41j41cwy0n13y94vzc97vpp7ajm4ksph-Boogie-unstable-2017-01-03.drv' failed
```
