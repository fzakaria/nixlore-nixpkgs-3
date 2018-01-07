From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flow: 0.62.0 -> 0.63.1
Date: Sun, 07 Jan 2018 04:35:15 +0000
Message-ID: <33550.r87090254@nixpkgs.nixlore.dev>
In-Reply-To: <33550@nixpkgs.nixlore.dev>
References: <33550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33550#pullrequestreview-87090254
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
  /nix/store/ycs02fisz4vz7x83ibghwmzsy68rpbq2-libXau-1.0.8
  /nix/store/zdprfa93927nxyj0ndbkfy0bsmjx2j0p-libev-4.24
  /nix/store/zw0qnxnxg3pqva0fpp8iv5rzsax4j3nq-libxcb-1.12
copying path '/nix/store/m0p866ryp1nk384l7s185xhsy3wqhm3c-libelf-0.8.13' from 'https://cache.nixos.org'...
copying path '/nix/store/i6xq77vxvd1axjkwqvrzz4fr9j443kpx-xproto-7.0.31' from 'https://cache.nixos.org'...
copying path '/nix/store/zdprfa93927nxyj0ndbkfy0bsmjx2j0p-libev-4.24' from 'https://cache.nixos.org'...
copying path '/nix/store/4zy3npwx1n2jkmh7nnwdqinhy3474ily-ocaml4.04.2-result-1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/ycs02fisz4vz7x83ibghwmzsy68rpbq2-libXau-1.0.8' from 'https://cache.nixos.org'...
copying path '/nix/store/rc6j9lw6yqxwajvmfbwwz2by5nfb05ii-libXdmcp-1.1.2' from 'https://cache.nixos.org'...
error: all build users are currently in use; consider creating additional users and adding them to the 'nixbld' group
```
