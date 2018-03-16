From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] arrow-cpp: init at 0.8.0
Date: Fri, 16 Mar 2018 20:35:27 +0000
Message-ID: <37196.c373837489@nixpkgs.nixlore.dev>
In-Reply-To: <37196@nixpkgs.nixlore.dev>
References: <37196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37196#issuecomment-373837489
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37196&attempt_id=16021411-6d7d-4c2b-877d-9904921fb6e1)

Attempted: arrow-cpp

Partial log (click to expand)
```
-- Installing: /nix/store/qwh3fjbxv4a14cfcqfjhqcp0w2vxfcjy-arrow-cpp-0.8.0/include/arrow/util/variant/variant_io.h
-- Installing: /nix/store/qwh3fjbxv4a14cfcqfjhqcp0w2vxfcjy-arrow-cpp-0.8.0/include/arrow/util/variant/variant_visitor.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qwh3fjbxv4a14cfcqfjhqcp0w2vxfcjy-arrow-cpp-0.8.0
shrinking /nix/store/qwh3fjbxv4a14cfcqfjhqcp0w2vxfcjy-arrow-cpp-0.8.0/lib/libarrow.so.0.0.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qwh3fjbxv4a14cfcqfjhqcp0w2vxfcjy-arrow-cpp-0.8.0/lib
patching script interpreter paths in /nix/store/qwh3fjbxv4a14cfcqfjhqcp0w2vxfcjy-arrow-cpp-0.8.0
checking for references to /build in /nix/store/qwh3fjbxv4a14cfcqfjhqcp0w2vxfcjy-arrow-cpp-0.8.0...
/nix/store/qwh3fjbxv4a14cfcqfjhqcp0w2vxfcjy-arrow-cpp-0.8.0
```
