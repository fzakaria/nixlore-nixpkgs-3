From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Skaware summer 2018 release
Date: Tue, 04 Sep 2018 08:59:03 +0000
Message-ID: <45970.c418293404@nixpkgs.nixlore.dev>
In-Reply-To: <45970@nixpkgs.nixlore.dev>
References: <45970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45970#issuecomment-418293404
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45970&attempt_id=0061ecab-0b16-437f-856d-74071b2f97c6)

Attempted: skalibs, execline, s6-portable-utils, s6-dns, s6-networking, s6

The following builds were skipped because they don't evaluate on x86_64-darwin: s6-linux-utils, s6-rc

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/8n560a7f73wl0py4am68cxx57ybvdd3r-s6-networking-2.3.0.3-doc
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/9ysrvdiask981q3xnqg9bc6j9siwqw8c-s6-networking-2.3.0.3
Checking for remaining source files
/nix/store/rkhnv7hdqr47phqpvnlnwy46lz01nhmn-skalibs-2.7.0.0-lib
/nix/store/rsq9nq5jn2kg82ki2k0wrlld5j2mwl7w-execline-2.5.0.1-bin
/nix/store/mblxwl24cs8v86wpz7r90v1lxf050qy9-s6-portable-utils-2.2.1.2-bin
/nix/store/df9hcfs848gjvx5wkdyvgqzvs8s4sdil-s6-dns-2.3.0.1-bin
/nix/store/wm961fpvkb5bhzffa3np026836206hw8-s6-networking-2.3.0.3-bin
/nix/store/122vflh4mckzwv8w16hbvvgggl38653f-s6-2.7.2.0
```
