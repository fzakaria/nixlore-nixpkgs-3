From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidcheck: init at unstable-2018-09-27
Date: Mon, 08 Oct 2018 18:16:28 +0000
Message-ID: <48048.c427931062@nixpkgs.nixlore.dev>
In-Reply-To: <48048@nixpkgs.nixlore.dev>
References: <48048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48048#issuecomment-427931062
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48048&attempt_id=3d8952aa-e829-4177-a018-7a6a83fef2eb)

Attempted: rapidcheck

Partial log (click to expand)
```
-- Installing: /nix/store/j6k6j99nzbfpj6p3xgxw61crbxkx4hnj-rapidcheck-unstable-2018-09-27/include/rapidcheck/Seq.h
-- Installing: /nix/store/j6k6j99nzbfpj6p3xgxw61crbxkx4hnj-rapidcheck-unstable-2018-09-27/include/rapidcheck/Shrinkable.h
-- Installing: /nix/store/j6k6j99nzbfpj6p3xgxw61crbxkx4hnj-rapidcheck-unstable-2018-09-27/share/rapidcheck/cmake/rapidcheckConfig.cmake
-- Installing: /nix/store/j6k6j99nzbfpj6p3xgxw61crbxkx4hnj-rapidcheck-unstable-2018-09-27/share/rapidcheck/cmake/rapidcheckConfig-release.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j6k6j99nzbfpj6p3xgxw61crbxkx4hnj-rapidcheck-unstable-2018-09-27
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j6k6j99nzbfpj6p3xgxw61crbxkx4hnj-rapidcheck-unstable-2018-09-27/lib
patching script interpreter paths in /nix/store/j6k6j99nzbfpj6p3xgxw61crbxkx4hnj-rapidcheck-unstable-2018-09-27
checking for references to /build in /nix/store/j6k6j99nzbfpj6p3xgxw61crbxkx4hnj-rapidcheck-unstable-2018-09-27...
```
