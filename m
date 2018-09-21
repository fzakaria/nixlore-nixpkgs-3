From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.mame: 2017-03-02 -> 2018-09-13
Date: Fri, 21 Sep 2018 16:35:15 +0000
Message-ID: <47137.c423597074@nixpkgs.nixlore.dev>
In-Reply-To: <47137@nixpkgs.nixlore.dev>
References: <47137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47137#issuecomment-423597074
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47137&attempt_id=17ffb397-75d4-4e1f-95a6-0a569a621e05)

Attempted: libretro.mame

Partial log (click to expand)
```
cp: error writing 'mame-9f9e6b6/hash/partner_cass.xml': No space left on device
cp: error writing 'mame-9f9e6b6/hash/partner_flop.xml': No space left on device
cp: error writing 'mame-9f9e6b6/hash/pasogo.xml': No space left on device
cp: error writing 'mame-9f9e6b6/hash/pb2000c.xml': No space left on device
cp: error writing 'mame-9f9e6b6/hash/pc1000.xml': No space left on device
cp: error writing 'mame-9f9e6b6/hash/pc1512_flop.xml': No space left on device
cp: error writing 'mame-9f9e6b6/hash/pc1512_hdd.xml': No space left on device
cp: error writing 'mame-9f9e6b6/hash/pc1640_flop.xml': No space left on device
error (ignored): error while flushing bzip2 file
error: writing to file: No space left on device
```
