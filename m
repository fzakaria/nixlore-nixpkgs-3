From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: 0.9.0 -> 0.10.0
Date: Wed, 03 Oct 2018 23:48:38 +0000
Message-ID: <47832.c426839924@nixpkgs.nixlore.dev>
In-Reply-To: <47832@nixpkgs.nixlore.dev>
References: <47832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47832#issuecomment-426839924
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47832&attempt_id=847a6034-2e0c-4019-856b-9c31035fe652)

Attempted: arrow-cpp

Partial log (click to expand)
```
-- Installing: /nix/store/wycy9msx7v14lfmmbn7s2vkar58230b0-arrow-cpp-0.10.0/lib/pkgconfig/arrow-python.pc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wycy9msx7v14lfmmbn7s2vkar58230b0-arrow-cpp-0.10.0
shrinking /nix/store/wycy9msx7v14lfmmbn7s2vkar58230b0-arrow-cpp-0.10.0/lib/libarrow.so.10.0.0
shrinking /nix/store/wycy9msx7v14lfmmbn7s2vkar58230b0-arrow-cpp-0.10.0/lib/libarrow_python.so.10.0.0
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wycy9msx7v14lfmmbn7s2vkar58230b0-arrow-cpp-0.10.0/lib
patching script interpreter paths in /nix/store/wycy9msx7v14lfmmbn7s2vkar58230b0-arrow-cpp-0.10.0
checking for references to /build in /nix/store/wycy9msx7v14lfmmbn7s2vkar58230b0-arrow-cpp-0.10.0...
/nix/store/wycy9msx7v14lfmmbn7s2vkar58230b0-arrow-cpp-0.10.0
```
