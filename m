From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmraid: fix w/musl (missing includes, -D_GNU_SOURCE)
Date: Tue, 19 Jun 2018 02:11:20 +0000
Message-ID: <42198.c398251983@nixpkgs.nixlore.dev>
In-Reply-To: <42198@nixpkgs.nixlore.dev>
References: <42198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42198#issuecomment-398251983
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42198&attempt_id=179972ad-563a-484f-babc-8f1537b0e237)

Attempted: dmraid

Partial log (click to expand)
```
these paths will be fetched (1.43 MiB download, 7.18 MiB unpacked):
  /nix/store/jr6rf21pssjfh5mjmdngkv6zhacqjc5w-dmraid-1.0.0.rc16
  /nix/store/r7d0z538y3wip4hfbx0inhqh76ly86wh-lvm2-2.02.177
copying path '/nix/store/r7d0z538y3wip4hfbx0inhqh76ly86wh-lvm2-2.02.177' from 'https://cache.nixos.org'...
copying path '/nix/store/jr6rf21pssjfh5mjmdngkv6zhacqjc5w-dmraid-1.0.0.rc16' from 'https://cache.nixos.org'...
/nix/store/jr6rf21pssjfh5mjmdngkv6zhacqjc5w-dmraid-1.0.0.rc16
```
