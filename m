From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: 2018.04.23.00 -> 2018.05.21.00
Date: Wed, 23 May 2018 07:18:38 +0000
Message-ID: <40970.c391245761@nixpkgs.nixlore.dev>
In-Reply-To: <40970@nixpkgs.nixlore.dev>
References: <40970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40970#issuecomment-391245761
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40970&attempt_id=7a396e4e-ddae-41c3-bc74-ddee5d25db45)

Attempted: folly

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/1n1389p7aqmgw058nvjqhmn2hkn0ds5w-folly-2018.05.21.00
shrinking /nix/store/1n1389p7aqmgw058nvjqhmn2hkn0ds5w-folly-2018.05.21.00/lib/libfolly.so.57.0.0
shrinking /nix/store/1n1389p7aqmgw058nvjqhmn2hkn0ds5w-folly-2018.05.21.00/lib/libfollybenchmark.so.57.0.0
shrinking /nix/store/1n1389p7aqmgw058nvjqhmn2hkn0ds5w-folly-2018.05.21.00/lib/libfollyinit.so.57.0.0
shrinking /nix/store/1n1389p7aqmgw058nvjqhmn2hkn0ds5w-folly-2018.05.21.00/lib/libfollylogging.so.57.0.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1n1389p7aqmgw058nvjqhmn2hkn0ds5w-folly-2018.05.21.00/lib
patching script interpreter paths in /nix/store/1n1389p7aqmgw058nvjqhmn2hkn0ds5w-folly-2018.05.21.00
checking for references to /build in /nix/store/1n1389p7aqmgw058nvjqhmn2hkn0ds5w-folly-2018.05.21.00...
/nix/store/1n1389p7aqmgw058nvjqhmn2hkn0ds5w-folly-2018.05.21.00
```
