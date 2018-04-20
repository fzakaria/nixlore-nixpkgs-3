From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: 2018.03.26.00 -> 2018.04.16.00
Date: Fri, 20 Apr 2018 13:19:03 +0000
Message-ID: <39243.c383093194@nixpkgs.nixlore.dev>
In-Reply-To: <39243@nixpkgs.nixlore.dev>
References: <39243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39243#issuecomment-383093194
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39243&attempt_id=5988bca6-dc51-421c-a8b1-6eaea5fa5df3)

Attempted: folly

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/sry603vl38d0xzgicscdpxm75b6kaz8g-folly-2018.04.16.00
shrinking /nix/store/sry603vl38d0xzgicscdpxm75b6kaz8g-folly-2018.04.16.00/lib/libfolly.so.57.0.0
shrinking /nix/store/sry603vl38d0xzgicscdpxm75b6kaz8g-folly-2018.04.16.00/lib/libfollybenchmark.so.57.0.0
shrinking /nix/store/sry603vl38d0xzgicscdpxm75b6kaz8g-folly-2018.04.16.00/lib/libfollylogging.so.57.0.0
shrinking /nix/store/sry603vl38d0xzgicscdpxm75b6kaz8g-folly-2018.04.16.00/lib/libfollyinit.so.57.0.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sry603vl38d0xzgicscdpxm75b6kaz8g-folly-2018.04.16.00/lib
patching script interpreter paths in /nix/store/sry603vl38d0xzgicscdpxm75b6kaz8g-folly-2018.04.16.00
checking for references to /build in /nix/store/sry603vl38d0xzgicscdpxm75b6kaz8g-folly-2018.04.16.00...
/nix/store/sry603vl38d0xzgicscdpxm75b6kaz8g-folly-2018.04.16.00
```
