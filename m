From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdkafka: 0.11.4 -> 0.11.5
Date: Sat, 21 Jul 2018 22:51:05 +0000
Message-ID: <43932.c406828366@nixpkgs.nixlore.dev>
In-Reply-To: <43932@nixpkgs.nixlore.dev>
References: <43932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43932#issuecomment-406828366
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43932&attempt_id=40868064-a2d5-4042-a24e-79596ec0de66)

Attempted: rdkafka

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source/src-cpp'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ygsflk84gbqds2dfzyqfrsva00c915dw-rdkafka-0.11.5
shrinking /nix/store/ygsflk84gbqds2dfzyqfrsva00c915dw-rdkafka-0.11.5/lib/librdkafka++.so.1
shrinking /nix/store/ygsflk84gbqds2dfzyqfrsva00c915dw-rdkafka-0.11.5/lib/librdkafka.so.1
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ygsflk84gbqds2dfzyqfrsva00c915dw-rdkafka-0.11.5/lib
patching script interpreter paths in /nix/store/ygsflk84gbqds2dfzyqfrsva00c915dw-rdkafka-0.11.5
checking for references to /build in /nix/store/ygsflk84gbqds2dfzyqfrsva00c915dw-rdkafka-0.11.5...
/nix/store/ygsflk84gbqds2dfzyqfrsva00c915dw-rdkafka-0.11.5
```
