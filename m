From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enable libtorrent and xmlrpc-c on darwin
Date: Wed, 04 Apr 2018 07:57:27 +0000
Message-ID: <38417.c378514143@nixpkgs.nixlore.dev>
In-Reply-To: <38417@nixpkgs.nixlore.dev>
References: <38417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38417#issuecomment-378514143
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38417&attempt_id=396b07ad-5023-4213-859f-c9de5b34836c)

Attempted: rtorrent

Partial log (click to expand)
```
these paths will be fetched (1.27 MiB download, 6.49 MiB unpacked):
  /nix/store/86jd4ffhrld1wbmzy7ndgyg4gxmizzlj-xmlrpc-c-1.39.12
  /nix/store/dfs7ak98qg0hjryz7zqg0gpsgwzy7863-libtorrent-20161212
  /nix/store/ln2rcz8xzv1v06cl0pyg17z7pjnpnnvq-cppunit-1.14.0
  /nix/store/s68a4vq292cmhai8ddgavg11s0kddfpy-rtorrent-20161023
copying path '/nix/store/ln2rcz8xzv1v06cl0pyg17z7pjnpnnvq-cppunit-1.14.0' from 'https://cache.nixos.org'...
copying path '/nix/store/86jd4ffhrld1wbmzy7ndgyg4gxmizzlj-xmlrpc-c-1.39.12' from 'https://cache.nixos.org'...
copying path '/nix/store/dfs7ak98qg0hjryz7zqg0gpsgwzy7863-libtorrent-20161212' from 'https://cache.nixos.org'...
copying path '/nix/store/s68a4vq292cmhai8ddgavg11s0kddfpy-rtorrent-20161023' from 'https://cache.nixos.org'...
/nix/store/s68a4vq292cmhai8ddgavg11s0kddfpy-rtorrent-20161023
```
