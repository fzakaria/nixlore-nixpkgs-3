From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Adding pkgsStatic: a fully static overlay
Date: Thu, 08 Nov 2018 20:55:17 +0000
Message-ID: <48803.c437152327@nixpkgs.nixlore.dev>
In-Reply-To: <48803@nixpkgs.nixlore.dev>
References: <48803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48803#issuecomment-437152327
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48803&attempt_id=9cdc4a66-92a7-47f7-811b-4383fedcba48)

Attempted: c-ares, libxml2, ncurses, openssl, perl, zlib

The following builds were skipped because they don't evaluate on x86_64-darwin: proot

Partial log (click to expand)
```
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


/nix/store/v0yghpanchlkix2xjd6gci3w3hppmx8a-c-ares-1.14.0
/nix/store/fy1lmal54cgkr714fv1iy3m5wprjks2h-libxml2-2.9.8-bin
/nix/store/snmcl9nfjj49h2j0s1qpvmsajhm91141-ncurses-6.1
/nix/store/89i7jmd8kc5lc4da0xmd2lbddzzmrnpg-openssl-1.0.2p-bin
/nix/store/rnbicw8zk4273agv4vla8kqbxpyqf8n9-perl-5.28.0
/nix/store/v8w9k5zzfidw4ik5rjxbpf9cfvbrj9s3-zlib-1.2.11
```
