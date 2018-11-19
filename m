From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebp: 1.0.0 -> 1.0.1
Date: Mon, 19 Nov 2018 12:09:25 +0000
Message-ID: <50712.c439872233@nixpkgs.nixlore.dev>
In-Reply-To: <50712@nixpkgs.nixlore.dev>
References: <50712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50712#issuecomment-439872233
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50712&attempt_id=2c5c473e-e2c7-4a91-a3e1-ae48cb57e4f4)

Attempted: libwebp

Partial log (click to expand)
```
shrinking /nix/store/7a8nz28x105hri3kvc5z9kxk0hqm3spj-libwebp-1.0.1/bin/cwebp
shrinking /nix/store/7a8nz28x105hri3kvc5z9kxk0hqm3spj-libwebp-1.0.1/bin/webpinfo
shrinking /nix/store/7a8nz28x105hri3kvc5z9kxk0hqm3spj-libwebp-1.0.1/bin/webpmux
shrinking /nix/store/7a8nz28x105hri3kvc5z9kxk0hqm3spj-libwebp-1.0.1/bin/img2webp
shrinking /nix/store/7a8nz28x105hri3kvc5z9kxk0hqm3spj-libwebp-1.0.1/bin/gif2webp
gzipping man pages under /nix/store/7a8nz28x105hri3kvc5z9kxk0hqm3spj-libwebp-1.0.1/share/man/
strip is /nix/store/j13c9z0z495wxdc97if8z451x53m1j25-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7a8nz28x105hri3kvc5z9kxk0hqm3spj-libwebp-1.0.1/lib  /nix/store/7a8nz28x105hri3kvc5z9kxk0hqm3spj-libwebp-1.0.1/bin
patching script interpreter paths in /nix/store/7a8nz28x105hri3kvc5z9kxk0hqm3spj-libwebp-1.0.1
checking for references to /build/ in /nix/store/7a8nz28x105hri3kvc5z9kxk0hqm3spj-libwebp-1.0.1...
```
