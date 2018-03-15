From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samplv1: 0.8.6 -> 0.9.0
Date: Thu, 15 Mar 2018 13:29:59 +0000
Message-ID: <37104.c373375748@nixpkgs.nixlore.dev>
In-Reply-To: <37104@nixpkgs.nixlore.dev>
References: <37104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37104#issuecomment-373375748
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37104&attempt_id=93114742-76c8-4b3a-9e8a-2427ade6edb8)

Attempted: samplv1

Partial log (click to expand)
```
shrinking /nix/store/ifwnw8ij6fa71fgqxjsxgzhc68pnx9l2-samplv1-0.9.0/lib/lv2/samplv1.lv2/samplv1.so
shrinking /nix/store/ifwnw8ij6fa71fgqxjsxgzhc68pnx9l2-samplv1-0.9.0/lib/libsamplv1_ui.so.0.9.0
shrinking /nix/store/ifwnw8ij6fa71fgqxjsxgzhc68pnx9l2-samplv1-0.9.0/lib/libsamplv1.so.0.9.0
gzipping man pages under /nix/store/ifwnw8ij6fa71fgqxjsxgzhc68pnx9l2-samplv1-0.9.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ifwnw8ij6fa71fgqxjsxgzhc68pnx9l2-samplv1-0.9.0/lib  /nix/store/ifwnw8ij6fa71fgqxjsxgzhc68pnx9l2-samplv1-0.9.0/bin
patching script interpreter paths in /nix/store/ifwnw8ij6fa71fgqxjsxgzhc68pnx9l2-samplv1-0.9.0
checking for references to /build in /nix/store/ifwnw8ij6fa71fgqxjsxgzhc68pnx9l2-samplv1-0.9.0...
postPatchMkspecs
/nix/store/ifwnw8ij6fa71fgqxjsxgzhc68pnx9l2-samplv1-0.9.0
```
