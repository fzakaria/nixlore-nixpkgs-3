From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitcoin: don't build things not used, enable parallel building
Date: Mon, 24 Sep 2018 03:27:41 +0000
Message-ID: <47258.c423870311@nixpkgs.nixlore.dev>
In-Reply-To: <47258@nixpkgs.nixlore.dev>
References: <47258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47258#issuecomment-423870311
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47258&attempt_id=9c0ef759-0487-4e95-96c3-68aacd118a44)

Attempted: bitcoin

Partial log (click to expand)
```
shrinking /nix/store/rhydjs9lm08qks2y2nvxbh8ifwrvpywq-bitcoin-0.16.3/bin/bitcoin-cli
shrinking /nix/store/rhydjs9lm08qks2y2nvxbh8ifwrvpywq-bitcoin-0.16.3/bin/bitcoin-qt
shrinking /nix/store/rhydjs9lm08qks2y2nvxbh8ifwrvpywq-bitcoin-0.16.3/lib/libbitcoinconsensus.so.0.0.0
gzipping man pages under /nix/store/rhydjs9lm08qks2y2nvxbh8ifwrvpywq-bitcoin-0.16.3/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rhydjs9lm08qks2y2nvxbh8ifwrvpywq-bitcoin-0.16.3/lib  /nix/store/rhydjs9lm08qks2y2nvxbh8ifwrvpywq-bitcoin-0.16.3/bin
patching script interpreter paths in /nix/store/rhydjs9lm08qks2y2nvxbh8ifwrvpywq-bitcoin-0.16.3
checking for references to /build in /nix/store/rhydjs9lm08qks2y2nvxbh8ifwrvpywq-bitcoin-0.16.3...
postPatchMkspecs
/nix/store/rhydjs9lm08qks2y2nvxbh8ifwrvpywq-bitcoin-0.16.3
```
