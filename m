From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yices: fix symlink created to match version
Date: Fri, 13 Jul 2018 00:32:13 +0000
Message-ID: <43445.c404690652@nixpkgs.nixlore.dev>
In-Reply-To: <43445@nixpkgs.nixlore.dev>
References: <43445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43445#issuecomment-404690652
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43445&attempt_id=2319c11a-2744-4bf7-8034-9828f9249375)

Attempted: yices

Partial log (click to expand)
```
shrinking /nix/store/khicb5xz78hb3y9fp9qf60xkyhbjpqsy-yices-2.6.0/lib/libyices.so.2.6.0
shrinking /nix/store/khicb5xz78hb3y9fp9qf60xkyhbjpqsy-yices-2.6.0/bin/yices-smt2
shrinking /nix/store/khicb5xz78hb3y9fp9qf60xkyhbjpqsy-yices-2.6.0/bin/yices-smt
shrinking /nix/store/khicb5xz78hb3y9fp9qf60xkyhbjpqsy-yices-2.6.0/bin/yices-sat
shrinking /nix/store/khicb5xz78hb3y9fp9qf60xkyhbjpqsy-yices-2.6.0/bin/yices
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/khicb5xz78hb3y9fp9qf60xkyhbjpqsy-yices-2.6.0/lib  /nix/store/khicb5xz78hb3y9fp9qf60xkyhbjpqsy-yices-2.6.0/bin
patching script interpreter paths in /nix/store/khicb5xz78hb3y9fp9qf60xkyhbjpqsy-yices-2.6.0
checking for references to /build in /nix/store/khicb5xz78hb3y9fp9qf60xkyhbjpqsy-yices-2.6.0...
/nix/store/khicb5xz78hb3y9fp9qf60xkyhbjpqsy-yices-2.6.0
```
