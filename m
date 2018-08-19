From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute: 4.17.0 -> 4.18.0
Date: Sun, 19 Aug 2018 13:17:31 +0000
Message-ID: <45218.c414127226@nixpkgs.nixlore.dev>
In-Reply-To: <45218@nixpkgs.nixlore.dev>
References: <45218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45218#issuecomment-414127226
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45218&attempt_id=4509c624-b5e8-45f1-8bf3-18772e507751)

Attempted: iproute

Partial log (click to expand)
```
shrinking /nix/store/crkydyik4rfx0ccm96bn7xq7ss034liz-iproute2-4.18.0/sbin/tc
shrinking /nix/store/crkydyik4rfx0ccm96bn7xq7ss034liz-iproute2-4.18.0/sbin/rtmon
shrinking /nix/store/crkydyik4rfx0ccm96bn7xq7ss034liz-iproute2-4.18.0/sbin/ip
gzipping man pages under /nix/store/crkydyik4rfx0ccm96bn7xq7ss034liz-iproute2-4.18.0/share/man/
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/crkydyik4rfx0ccm96bn7xq7ss034liz-iproute2-4.18.0/lib  /nix/store/crkydyik4rfx0ccm96bn7xq7ss034liz-iproute2-4.18.0/sbin
patching script interpreter paths in /nix/store/crkydyik4rfx0ccm96bn7xq7ss034liz-iproute2-4.18.0
checking for references to /build in /nix/store/crkydyik4rfx0ccm96bn7xq7ss034liz-iproute2-4.18.0...
moving /nix/store/crkydyik4rfx0ccm96bn7xq7ss034liz-iproute2-4.18.0/sbin/* to /nix/store/crkydyik4rfx0ccm96bn7xq7ss034liz-iproute2-4.18.0/bin
/nix/store/crkydyik4rfx0ccm96bn7xq7ss034liz-iproute2-4.18.0
```
