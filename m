From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urlscan: 0.8.9 -> 0.9.0
Date: Fri, 24 Aug 2018 02:14:54 +0000
Message-ID: <45532.c415629943@nixpkgs.nixlore.dev>
In-Reply-To: <45532@nixpkgs.nixlore.dev>
References: <45532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45532#issuecomment-415629943
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45532&attempt_id=a3a7e816-9496-4b5b-9a0c-024f0d9feaab)

Attempted: urlscan

Partial log (click to expand)
```
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/myjqwydkqza4rkrz1m8rd4zykhpaz2ph-urlscan-0.9.0
gzipping man pages under /nix/store/myjqwydkqza4rkrz1m8rd4zykhpaz2ph-urlscan-0.9.0/share/man/
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/myjqwydkqza4rkrz1m8rd4zykhpaz2ph-urlscan-0.9.0/lib  /nix/store/myjqwydkqza4rkrz1m8rd4zykhpaz2ph-urlscan-0.9.0/bin
patching script interpreter paths in /nix/store/myjqwydkqza4rkrz1m8rd4zykhpaz2ph-urlscan-0.9.0
checking for references to /build in /nix/store/myjqwydkqza4rkrz1m8rd4zykhpaz2ph-urlscan-0.9.0...
wrapping `/nix/store/myjqwydkqza4rkrz1m8rd4zykhpaz2ph-urlscan-0.9.0/bin/urlscan'...
/nix/store/myjqwydkqza4rkrz1m8rd4zykhpaz2ph-urlscan-0.9.0
```
