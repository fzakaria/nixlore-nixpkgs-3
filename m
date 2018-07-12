From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: don't use LLVM w/musl on non-cross
Date: Thu, 12 Jul 2018 03:00:34 +0000
Message-ID: <43400.c404374244@nixpkgs.nixlore.dev>
In-Reply-To: <43400@nixpkgs.nixlore.dev>
References: <43400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43400#issuecomment-404374244
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43400&attempt_id=9c493929-8d7d-44c1-b5f6-30613907e28f)

Attempted: ghc

Partial log (click to expand)
```
these paths will be fetched (113.51 MiB download, 1527.08 MiB unpacked):
  /nix/store/h1g0xkx70kj4znj6i8x607qgzcg28pjk-ghc-8.4.3-doc
  /nix/store/v2qr71m53qpcgjkbc84iggr72f0zivhw-ghc-8.4.3
copying path '/nix/store/h1g0xkx70kj4znj6i8x607qgzcg28pjk-ghc-8.4.3-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/v2qr71m53qpcgjkbc84iggr72f0zivhw-ghc-8.4.3' from 'https://cache.nixos.org'...
/nix/store/v2qr71m53qpcgjkbc84iggr72f0zivhw-ghc-8.4.3
```
