From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libXfixes: 5.0.2 -> 5.0.3
Date: Tue, 20 Mar 2018 20:56:04 +0000
Message-ID: <37488.c374753501@nixpkgs.nixlore.dev>
In-Reply-To: <37488@nixpkgs.nixlore.dev>
References: <37488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37488#issuecomment-374753501
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37488&attempt_id=e1960755-ccd3-40a5-95f5-a0fa7806b052)

Attempted: xorg.libXfixes

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3q29mqsjlhavasjy2b27lgxmyixjj4am-libXfixes-5.0.3/lib
patching script interpreter paths in /nix/store/3q29mqsjlhavasjy2b27lgxmyixjj4am-libXfixes-5.0.3
checking for references to /build in /nix/store/3q29mqsjlhavasjy2b27lgxmyixjj4am-libXfixes-5.0.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/dc5app79s86c86cmwzba38axwd4bjxrq-libXfixes-5.0.3-dev
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dc5app79s86c86cmwzba38axwd4bjxrq-libXfixes-5.0.3-dev/lib
patching script interpreter paths in /nix/store/dc5app79s86c86cmwzba38axwd4bjxrq-libXfixes-5.0.3-dev
checking for references to /build in /nix/store/dc5app79s86c86cmwzba38axwd4bjxrq-libXfixes-5.0.3-dev...
/nix/store/3q29mqsjlhavasjy2b27lgxmyixjj4am-libXfixes-5.0.3
```
