From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: disable parallel building on Darwin
Date: Mon, 26 Nov 2018 21:27:00 +0000
Message-ID: <51066.c441804054@nixpkgs.nixlore.dev>
In-Reply-To: <51066@nixpkgs.nixlore.dev>
References: <51066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51066#issuecomment-441804054
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51066&attempt_id=0f5d006f-efd8-4304-abc0-258b748dabb8)

Attempted: valgrind

Partial log (click to expand)
```
/nix/store/rjqps601lgxv6b9d8p9bv05qvaknhsf6-valgrind-3.14.0/bin/callgrind_control: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/maxij11md81wwwc9nh9c7nz40b7m0n1w-perl-5.28.0/bin/perl -w"
strip is /nix/store/mvpvjar6m4jpjcz48715w2pax53djv6g-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/x1l73y95sgchwd9mjv18yqggaxxg2465-valgrind-3.14.0-dev/lib
patching script interpreter paths in /nix/store/x1l73y95sgchwd9mjv18yqggaxxg2465-valgrind-3.14.0-dev
gzipping man pages under /nix/store/dxh3xdlnh9sm02mmh03wv0v7mn0biiz7-valgrind-3.14.0-man/share/man/
strip is /nix/store/mvpvjar6m4jpjcz48715w2pax53djv6g-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/dxh3xdlnh9sm02mmh03wv0v7mn0biiz7-valgrind-3.14.0-man
strip is /nix/store/mvpvjar6m4jpjcz48715w2pax53djv6g-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/4qms5m1kvfvpja27lnnvs2yy6p7i0p54-valgrind-3.14.0-doc
/nix/store/rjqps601lgxv6b9d8p9bv05qvaknhsf6-valgrind-3.14.0
```
