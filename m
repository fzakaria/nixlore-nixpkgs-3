From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoclue2: 2.4.12 -> 2.5.1
Date: Fri, 30 Nov 2018 22:30:03 +0000
Message-ID: <48438.c443359161@nixpkgs.nixlore.dev>
In-Reply-To: <48438@nixpkgs.nixlore.dev>
References: <48438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48438#issuecomment-443359161
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48438&attempt_id=bea460a3-3083-4e57-8180-d1299f1c595f)

Attempted: geoclue2

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/007k204zyjkl2xkds6k4c6f15jxnvr2v-geoclue-2.5.1-dev
strip is /nix/store/bbla06nbjnpi55x9b3zm945vq1mf5fbh-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/007k204zyjkl2xkds6k4c6f15jxnvr2v-geoclue-2.5.1-dev/lib
patching script interpreter paths in /nix/store/007k204zyjkl2xkds6k4c6f15jxnvr2v-geoclue-2.5.1-dev
checking for references to /build/ in /nix/store/007k204zyjkl2xkds6k4c6f15jxnvr2v-geoclue-2.5.1-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/i912ikz7b874iskz6jz4hxg21qll0y3p-geoclue-2.5.1-devdoc
strip is /nix/store/bbla06nbjnpi55x9b3zm945vq1mf5fbh-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/i912ikz7b874iskz6jz4hxg21qll0y3p-geoclue-2.5.1-devdoc
checking for references to /build/ in /nix/store/i912ikz7b874iskz6jz4hxg21qll0y3p-geoclue-2.5.1-devdoc...
/nix/store/3bhhsyds923mp2p1k3v44lzwk7llbpm9-geoclue-2.5.1
```
