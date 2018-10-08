From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidcheck: init at unstable-2018-09-27
Date: Mon, 08 Oct 2018 14:38:02 +0000
Message-ID: <48048.c427860441@nixpkgs.nixlore.dev>
In-Reply-To: <48048@nixpkgs.nixlore.dev>
References: <48048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48048#issuecomment-427860441
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48048&attempt_id=ce5eecfc-961b-4570-998a-9cd6263d4bba)

Attempted: rapidcheck

Partial log (click to expand)
```
-- Installing: /nix/store/jwz2xf01k1nr6vryxs8mpnn7kcvvgm5a-rapidcheck-git-20180927/include/rapidcheck/fn/Common.hpp
-- Installing: /nix/store/jwz2xf01k1nr6vryxs8mpnn7kcvvgm5a-rapidcheck-git-20180927/include/rapidcheck.h
-- Installing: /nix/store/jwz2xf01k1nr6vryxs8mpnn7kcvvgm5a-rapidcheck-git-20180927/share/rapidcheck/cmake/rapidcheckConfig.cmake
-- Installing: /nix/store/jwz2xf01k1nr6vryxs8mpnn7kcvvgm5a-rapidcheck-git-20180927/share/rapidcheck/cmake/rapidcheckConfig-release.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jwz2xf01k1nr6vryxs8mpnn7kcvvgm5a-rapidcheck-git-20180927
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jwz2xf01k1nr6vryxs8mpnn7kcvvgm5a-rapidcheck-git-20180927/lib
patching script interpreter paths in /nix/store/jwz2xf01k1nr6vryxs8mpnn7kcvvgm5a-rapidcheck-git-20180927
checking for references to /build in /nix/store/jwz2xf01k1nr6vryxs8mpnn7kcvvgm5a-rapidcheck-git-20180927...
```
