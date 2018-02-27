From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcms2: 2.8 -> 2.9
Date: Tue, 27 Feb 2018 14:19:51 +0000
Message-ID: <35756.c368892787@nixpkgs.nixlore.dev>
In-Reply-To: <35756@nixpkgs.nixlore.dev>
References: <35756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35756#issuecomment-368892787
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35756&attempt_id=a2a4215d-f4ec-411a-8ac9-c24b3d1e6dea)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/kvqr2d38bgh1y0d3siw9q96hjzivc8km-lcms2-2.9-dev/lib
patching script interpreter paths in /nix/store/kvqr2d38bgh1y0d3siw9q96hjzivc8km-lcms2-2.9-dev
checking for references to /build in /nix/store/kvqr2d38bgh1y0d3siw9q96hjzivc8km-lcms2-2.9-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/cv8gs59mbp45m1cnhfzg8j12fx7vjnxg-lcms2-2.9
shrinking /nix/store/cv8gs59mbp45m1cnhfzg8j12fx7vjnxg-lcms2-2.9/lib/liblcms2.so.2.0.8
strip is /nix/store/3l67pallq6xda4rgygnpaj8rhcqvzh6d-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cv8gs59mbp45m1cnhfzg8j12fx7vjnxg-lcms2-2.9/lib
patching script interpreter paths in /nix/store/cv8gs59mbp45m1cnhfzg8j12fx7vjnxg-lcms2-2.9
checking for references to /build in /nix/store/cv8gs59mbp45m1cnhfzg8j12fx7vjnxg-lcms2-2.9...
/nix/store/3zgyazpjcfi4qsqdcfvcj8f4qh39xwly-lcms2-2.9-bin
```
