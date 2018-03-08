From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidjson: fix build error with gcc7
Date: Thu, 08 Mar 2018 22:06:30 +0000
Message-ID: <36512.c371640880@nixpkgs.nixlore.dev>
In-Reply-To: <36512@nixpkgs.nixlore.dev>
References: <36512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36512#issuecomment-371640880
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36512&attempt_id=b9a313de-4dfa-4a37-b20c-381abbcb050a)

Partial log (click to expand)
```
-- Installing: /nix/store/7lzamjflhr89jfhdk46l6m1qp0401fdl-rapidjson-1.1.0/share/doc/RapidJSON/examples/capitalize/capitalize.cpp
-- Installing: /nix/store/7lzamjflhr89jfhdk46l6m1qp0401fdl-rapidjson-1.1.0/lib/cmake/RapidJSON/RapidJSONConfig.cmake
-- Installing: /nix/store/7lzamjflhr89jfhdk46l6m1qp0401fdl-rapidjson-1.1.0/lib/cmake/RapidJSON/RapidJSONConfigVersion.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7lzamjflhr89jfhdk46l6m1qp0401fdl-rapidjson-1.1.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7lzamjflhr89jfhdk46l6m1qp0401fdl-rapidjson-1.1.0/lib
patching script interpreter paths in /nix/store/7lzamjflhr89jfhdk46l6m1qp0401fdl-rapidjson-1.1.0
checking for references to /build in /nix/store/7lzamjflhr89jfhdk46l6m1qp0401fdl-rapidjson-1.1.0...
/nix/store/7lzamjflhr89jfhdk46l6m1qp0401fdl-rapidjson-1.1.0
```
