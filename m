From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.mame: 2017-03-02 -> 2018-09-13
Date: Fri, 21 Sep 2018 16:08:19 +0000
Message-ID: <47137.c423588160@nixpkgs.nixlore.dev>
In-Reply-To: <47137@nixpkgs.nixlore.dev>
References: <47137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47137#issuecomment-423588160
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47137&attempt_id=1cc62f8a-c753-433c-ba8e-228919039a03)

Attempted: libretro.mame

Partial log (click to expand)
```
cp: error writing 'mame-9f9e6b6/src/devices/machine/x76f100.h': No space left on device
cp: error writing 'mame-9f9e6b6/src/devices/machine/ym2148.cpp': No space left on device
cp: error writing 'mame-9f9e6b6/src/devices/machine/ym2148.h': No space left on device
cp: error writing 'mame-9f9e6b6/src/devices/machine/ym3802.cpp': No space left on device
cp: error writing 'mame-9f9e6b6/src/devices/machine/ym3802.h': No space left on device
cp: error writing 'mame-9f9e6b6/src/devices/machine/z80ctc.cpp': No space left on device
cp: error writing 'mame-9f9e6b6/src/devices/machine/z80ctc.h': No space left on device
cp: error writing 'mame-9f9e6b6/src/devices/machine/z80daisy.cpp': No space left on device
error (ignored): error while flushing bzip2 file
error: writing to file: No space left on device
```
