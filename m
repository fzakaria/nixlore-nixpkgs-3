From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giac: remove liblapackWithAtlas dependency
Date: Sun, 13 May 2018 11:15:58 +0000
Message-ID: <40430.c388619266@nixpkgs.nixlore.dev>
In-Reply-To: <40430@nixpkgs.nixlore.dev>
References: <40430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40430#issuecomment-388619266
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40430&attempt_id=109b1e97-c200-495b-9b58-0bc1c66790f6)

Attempted: giac

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ybxvnbnskhn3h9p8f14brd33y3125gkh-giac-1.4.9-59/lib  /nix/store/ybxvnbnskhn3h9p8f14brd33y3125gkh-giac-1.4.9-59/bin
patching script interpreter paths in /nix/store/ybxvnbnskhn3h9p8f14brd33y3125gkh-giac-1.4.9-59
/nix/store/ybxvnbnskhn3h9p8f14brd33y3125gkh-giac-1.4.9-59/bin/pgiac: interpreter directive changed from "/usr/bin/perl" to "/nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/ybxvnbnskhn3h9p8f14brd33y3125gkh-giac-1.4.9-59...
shrinking RPATHs of ELF executables and libraries in /nix/store/jmfzjb9jq4blf3vsrhmr4ck850i0s816-giac-1.4.9-59-doc
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/jmfzjb9jq4blf3vsrhmr4ck850i0s816-giac-1.4.9-59-doc
checking for references to /build in /nix/store/jmfzjb9jq4blf3vsrhmr4ck850i0s816-giac-1.4.9-59-doc...
/nix/store/ybxvnbnskhn3h9p8f14brd33y3125gkh-giac-1.4.9-59
```
