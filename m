From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] padthv1: 0.8.6 -> 0.9.0
Date: Thu, 15 Mar 2018 07:18:22 +0000
Message-ID: <37074.c373283608@nixpkgs.nixlore.dev>
In-Reply-To: <37074@nixpkgs.nixlore.dev>
References: <37074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37074#issuecomment-373283608
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37074&attempt_id=4546b56a-c08a-46ea-8160-86efadfc77a2)

Attempted: padthv1

Partial log (click to expand)
```
shrinking /nix/store/dq221fx3mi36pnx78rglcqgqj0yv1rxq-padthv1-0.9.0/lib/lv2/padthv1.lv2/padthv1.so
shrinking /nix/store/dq221fx3mi36pnx78rglcqgqj0yv1rxq-padthv1-0.9.0/lib/libpadthv1_ui.so.0.9.0
shrinking /nix/store/dq221fx3mi36pnx78rglcqgqj0yv1rxq-padthv1-0.9.0/lib/libpadthv1.so.0.9.0
gzipping man pages under /nix/store/dq221fx3mi36pnx78rglcqgqj0yv1rxq-padthv1-0.9.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dq221fx3mi36pnx78rglcqgqj0yv1rxq-padthv1-0.9.0/lib  /nix/store/dq221fx3mi36pnx78rglcqgqj0yv1rxq-padthv1-0.9.0/bin
patching script interpreter paths in /nix/store/dq221fx3mi36pnx78rglcqgqj0yv1rxq-padthv1-0.9.0
checking for references to /build in /nix/store/dq221fx3mi36pnx78rglcqgqj0yv1rxq-padthv1-0.9.0...
postPatchMkspecs
/nix/store/dq221fx3mi36pnx78rglcqgqj0yv1rxq-padthv1-0.9.0
```
