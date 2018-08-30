From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpcbind: 0.2.4 -> 1.2.5
Date: Thu, 30 Aug 2018 22:18:19 +0000
Message-ID: <45154.c417485495@nixpkgs.nixlore.dev>
In-Reply-To: <45154@nixpkgs.nixlore.dev>
References: <45154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45154#issuecomment-417485495
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45154&attempt_id=33c32e32-afa4-49f9-8a30-348148cfb076)

Attempted: rpcbind

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/0r9wrz28gmrpmb3b1cak9g3wl3y9gfjf-rpcbind-1.2.5
shrinking /nix/store/0r9wrz28gmrpmb3b1cak9g3wl3y9gfjf-rpcbind-1.2.5/sbin/rpcbind
shrinking /nix/store/0r9wrz28gmrpmb3b1cak9g3wl3y9gfjf-rpcbind-1.2.5/bin/rpcinfo
gzipping man pages under /nix/store/0r9wrz28gmrpmb3b1cak9g3wl3y9gfjf-rpcbind-1.2.5/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0r9wrz28gmrpmb3b1cak9g3wl3y9gfjf-rpcbind-1.2.5/bin  /nix/store/0r9wrz28gmrpmb3b1cak9g3wl3y9gfjf-rpcbind-1.2.5/sbin
patching script interpreter paths in /nix/store/0r9wrz28gmrpmb3b1cak9g3wl3y9gfjf-rpcbind-1.2.5
checking for references to /build in /nix/store/0r9wrz28gmrpmb3b1cak9g3wl3y9gfjf-rpcbind-1.2.5...
moving /nix/store/0r9wrz28gmrpmb3b1cak9g3wl3y9gfjf-rpcbind-1.2.5/sbin/* to /nix/store/0r9wrz28gmrpmb3b1cak9g3wl3y9gfjf-rpcbind-1.2.5/bin
/nix/store/0r9wrz28gmrpmb3b1cak9g3wl3y9gfjf-rpcbind-1.2.5
```
