From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] getmail: 5.4 -> 5.5
Date: Tue, 27 Feb 2018 02:48:59 +0000
Message-ID: <35707.c368728682@nixpkgs.nixlore.dev>
In-Reply-To: <35707@nixpkgs.nixlore.dev>
References: <35707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35707#issuecomment-368728682
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35707&attempt_id=2c1e8e7e-e42a-4b76-bda2-c7555dea9dc6)

Partial log (click to expand)
```
gzipping man pages under /nix/store/irkj3sjsplms6n6ca7kvw5g8l0gc39qp-getmail-5.5/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/irkj3sjsplms6n6ca7kvw5g8l0gc39qp-getmail-5.5/lib  /nix/store/irkj3sjsplms6n6ca7kvw5g8l0gc39qp-getmail-5.5/bin
patching script interpreter paths in /nix/store/irkj3sjsplms6n6ca7kvw5g8l0gc39qp-getmail-5.5
checking for references to /build in /nix/store/irkj3sjsplms6n6ca7kvw5g8l0gc39qp-getmail-5.5...
wrapping `/nix/store/irkj3sjsplms6n6ca7kvw5g8l0gc39qp-getmail-5.5/bin/getmail'...
wrapping `/nix/store/irkj3sjsplms6n6ca7kvw5g8l0gc39qp-getmail-5.5/bin/getmail_fetch'...
wrapping `/nix/store/irkj3sjsplms6n6ca7kvw5g8l0gc39qp-getmail-5.5/bin/getmail_maildir'...
wrapping `/nix/store/irkj3sjsplms6n6ca7kvw5g8l0gc39qp-getmail-5.5/bin/getmail_mbox'...
/nix/store/irkj3sjsplms6n6ca7kvw5g8l0gc39qp-getmail-5.5
```
