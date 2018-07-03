From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gauche: 0.9.5 -> 0.9.6
Date: Tue, 03 Jul 2018 16:33:08 +0000
Message-ID: <42919.c402217875@nixpkgs.nixlore.dev>
In-Reply-To: <42919@nixpkgs.nixlore.dev>
References: <42919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42919#issuecomment-402217875
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42919&attempt_id=feb78ba1-bf8b-4957-adfc-b04a377dd494)

Attempted: gauche

Partial log (click to expand)
```
shrinking /nix/store/qb1l3xarz1hnl1w5sy6yz3vz0636snla-gauche-0.9.6/lib/gauche-0.9/0.9.6/aarch64-unknown-linux-gnu/gauche--parameter.so
shrinking /nix/store/qb1l3xarz1hnl1w5sy6yz3vz0636snla-gauche-0.9.6/lib/gauche-0.9/0.9.6/aarch64-unknown-linux-gnu/gauche--dictionary.so
shrinking /nix/store/qb1l3xarz1hnl1w5sy6yz3vz0636snla-gauche-0.9.6/lib/gauche-0.9/0.9.6/aarch64-unknown-linux-gnu/gauche--sequence.so
shrinking /nix/store/qb1l3xarz1hnl1w5sy6yz3vz0636snla-gauche-0.9.6/lib/gauche-0.9/0.9.6/aarch64-unknown-linux-gnu/gauche--collection.so
gzipping man pages under /nix/store/qb1l3xarz1hnl1w5sy6yz3vz0636snla-gauche-0.9.6/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qb1l3xarz1hnl1w5sy6yz3vz0636snla-gauche-0.9.6/lib  /nix/store/qb1l3xarz1hnl1w5sy6yz3vz0636snla-gauche-0.9.6/bin
patching script interpreter paths in /nix/store/qb1l3xarz1hnl1w5sy6yz3vz0636snla-gauche-0.9.6
checking for references to /build in /nix/store/qb1l3xarz1hnl1w5sy6yz3vz0636snla-gauche-0.9.6...
/nix/store/qb1l3xarz1hnl1w5sy6yz3vz0636snla-gauche-0.9.6
```
