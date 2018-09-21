From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.mame: 2017-03-02 -> 2018-09-13
Date: Fri, 21 Sep 2018 16:27:15 +0000
Message-ID: <47137.c423594476@nixpkgs.nixlore.dev>
In-Reply-To: <47137@nixpkgs.nixlore.dev>
References: <47137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47137#issuecomment-423594476
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47137&attempt_id=6cd44c5b-be06-462a-b21a-c9cda68132d0)

Attempted: libretro.mame

Partial log (click to expand)
```
cp: error writing 'mame-9f9e6b6/regtests/jedutil/baseline/18cv8/pal14l4-to-peel18cv8.txt': No space left on device
cp: error writing 'mame-9f9e6b6/regtests/jedutil/baseline/18cv8/pal16h2-to-peel18cv8.txt': No space left on device
cp: error writing 'mame-9f9e6b6/regtests/jedutil/baseline/18cv8/pal16l2-to-peel18cv8.txt': No space left on device
cp: error writing 'mame-9f9e6b6/regtests/jedutil/baseline/18cv8/pal16l8-to-peel18cv8.txt': No space left on device
cp: error writing 'mame-9f9e6b6/regtests/jedutil/baseline/18cv8/pal16r4-to-peel18cv8.txt': No space left on device
cp: error writing 'mame-9f9e6b6/regtests/jedutil/baseline/18cv8/pal16r6-to-peel18cv8.txt': No space left on device
cp: error writing 'mame-9f9e6b6/regtests/jedutil/baseline/18cv8/pal16r8-to-peel18cv8.txt': No space left on device
cp: error writing 'mame-9f9e6b6/regtests/jedutil/baseline/ampal18p8/pal10h8-as-ampal18p8.txt': No space left on device
error (ignored): error while flushing bzip2 file
error: writing to file: No space left on device
```
