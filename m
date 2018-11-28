From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Adding pkgsStatic: a fully static overlay
Date: Wed, 28 Nov 2018 20:31:56 +0000
Message-ID: <48803.c442594215@nixpkgs.nixlore.dev>
In-Reply-To: <48803@nixpkgs.nixlore.dev>
References: <48803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48803#issuecomment-442594215
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48803&attempt_id=ba5082c3-622e-4e9d-b8e1-bf50d1ed0ef8)

Attempted: c-ares, ncurses, openssl, perl, stdenv, zlib

The following builds were skipped because they don't evaluate on x86_64-darwin: proot

Partial log (click to expand)
```
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


/nix/store/pnf2j3642cx94bsz21wyz194mv76zivn-c-ares-1.15.0
/nix/store/ja4av83fr8mnqxamkf7dwy4rw51k0inh-ncurses-6.1
/nix/store/9vidwdsdm5iawn5law05xy412x3qdbl8-openssl-1.0.2p-bin
/nix/store/maxij11md81wwwc9nh9c7nz40b7m0n1w-perl-5.28.0
/nix/store/ljh3mi6z5xdqz92vp99pilq6z242v3na-stdenv-darwin
/nix/store/xa206623g1r8z56x9qaf2kqzvk5qvrb3-zlib-1.2.11
```
