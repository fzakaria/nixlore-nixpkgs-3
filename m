From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] connman: 1.35 -> 1.36
Date: Sat, 19 May 2018 15:38:37 +0000
Message-ID: <40775.c390413027@nixpkgs.nixlore.dev>
In-Reply-To: <40775@nixpkgs.nixlore.dev>
References: <40775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40775#issuecomment-390413027
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40775&attempt_id=cbb9d2d6-ac70-40c0-bb3d-df3007306d37)

Attempted: connman

Partial log (click to expand)
```
shrinking /nix/store/1194a10nnr2d92vqijkf09zlqznix5kl-connman-1.36/lib/connman/scripts/openconnect-script
shrinking /nix/store/1194a10nnr2d92vqijkf09zlqznix5kl-connman-1.36/lib/connman/scripts/openvpn-script
shrinking /nix/store/1194a10nnr2d92vqijkf09zlqznix5kl-connman-1.36/lib/connman/plugins-vpn/pptp.so
gzipping man pages under /nix/store/1194a10nnr2d92vqijkf09zlqznix5kl-connman-1.36/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1194a10nnr2d92vqijkf09zlqznix5kl-connman-1.36/lib  /nix/store/1194a10nnr2d92vqijkf09zlqznix5kl-connman-1.36/bin  /nix/store/1194a10nnr2d92vqijkf09zlqznix5kl-connman-1.36/sbin
patching script interpreter paths in /nix/store/1194a10nnr2d92vqijkf09zlqznix5kl-connman-1.36
checking for references to /build in /nix/store/1194a10nnr2d92vqijkf09zlqznix5kl-connman-1.36...
moving /nix/store/1194a10nnr2d92vqijkf09zlqznix5kl-connman-1.36/sbin/* to /nix/store/1194a10nnr2d92vqijkf09zlqznix5kl-connman-1.36/bin
/nix/store/1194a10nnr2d92vqijkf09zlqznix5kl-connman-1.36
```
