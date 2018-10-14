From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanoflann: 1.2.3 -> 1.3.0
Date: Sun, 14 Oct 2018 10:37:47 +0000
Message-ID: <48384.c429615570@nixpkgs.nixlore.dev>
In-Reply-To: <48384@nixpkgs.nixlore.dev>
References: <48384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48384#issuecomment-429615570
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48384&attempt_id=cedd59f0-7ca2-49da-a050-ed96fc391ffd)

Attempted: nanoflann

Partial log (click to expand)
```
-- Installing: /nix/store/rqqph2rs530vl2n4s4jx0j4kszxp8wcf-nanoflann-1.3.0/lib/cmake/nanoflann/nanoflannTargets.cmake
-- Installing: /nix/store/rqqph2rs530vl2n4s4jx0j4kszxp8wcf-nanoflann-1.3.0/lib/pkgconfig/nanoflann.pc
-- Installing: /nix/store/rqqph2rs530vl2n4s4jx0j4kszxp8wcf-nanoflann-1.3.0/lib/cmake/nanoflann/nanoflannConfig.cmake
-- Installing: /nix/store/rqqph2rs530vl2n4s4jx0j4kszxp8wcf-nanoflann-1.3.0/lib/cmake/nanoflann/nanoflannConfigVersion.cmake
-- Installing: /nix/store/rqqph2rs530vl2n4s4jx0j4kszxp8wcf-nanoflann-1.3.0/include/nanoflann.hpp
post-installation fixup
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rqqph2rs530vl2n4s4jx0j4kszxp8wcf-nanoflann-1.3.0/lib
patching script interpreter paths in /nix/store/rqqph2rs530vl2n4s4jx0j4kszxp8wcf-nanoflann-1.3.0
/nix/store/rqqph2rs530vl2n4s4jx0j4kszxp8wcf-nanoflann-1.3.0
```
