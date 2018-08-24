From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvdb: 5.1.0 -> 5.2.0
Date: Fri, 24 Aug 2018 06:56:22 +0000
Message-ID: <45550.c415669650@nixpkgs.nixlore.dev>
In-Reply-To: <45550@nixpkgs.nixlore.dev>
References: <45550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45550#issuecomment-415669650
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45550&attempt_id=b33b19c8-a909-4546-b6a5-092bb2a43f16)

Attempted: openvdb

Partial log (click to expand)
```
    popd > /dev/null
Copied libopenvdb to /nix/store/840gvv10djphmmm2gjsc0mg9dkwrkd8v-openvdb-5.2.0/lib
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/840gvv10djphmmm2gjsc0mg9dkwrkd8v-openvdb-5.2.0
shrinking /nix/store/840gvv10djphmmm2gjsc0mg9dkwrkd8v-openvdb-5.2.0/lib/libopenvdb.so.5.2.0
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/840gvv10djphmmm2gjsc0mg9dkwrkd8v-openvdb-5.2.0/lib
patching script interpreter paths in /nix/store/840gvv10djphmmm2gjsc0mg9dkwrkd8v-openvdb-5.2.0
checking for references to /build in /nix/store/840gvv10djphmmm2gjsc0mg9dkwrkd8v-openvdb-5.2.0...
/nix/store/840gvv10djphmmm2gjsc0mg9dkwrkd8v-openvdb-5.2.0
```
