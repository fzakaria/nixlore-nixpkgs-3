From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: 1.8.2 -> 1.8.8
Date: Fri, 17 Aug 2018 09:42:05 +0000
Message-ID: <45224.c413814143@nixpkgs.nixlore.dev>
In-Reply-To: <45224@nixpkgs.nixlore.dev>
References: <45224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45224#issuecomment-413814143
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45224&attempt_id=fa00f1f7-bbb0-4a01-8c87-2bd4559af309)

Attempted: harfbuzz

Partial log (click to expand)
```
checking for references to /build in /nix/store/nh34b31yfmizgv8zwx49s3hyxdm92v45-harfbuzz-1.8.8...
shrinking RPATHs of ELF executables and libraries in /nix/store/yi46m7s5i8g0qfvl0gb91p42ka9i1sa5-harfbuzz-1.8.8-dev
shrinking /nix/store/yi46m7s5i8g0qfvl0gb91p42ka9i1sa5-harfbuzz-1.8.8-dev/bin/hb-view
shrinking /nix/store/yi46m7s5i8g0qfvl0gb91p42ka9i1sa5-harfbuzz-1.8.8-dev/bin/hb-subset
shrinking /nix/store/yi46m7s5i8g0qfvl0gb91p42ka9i1sa5-harfbuzz-1.8.8-dev/bin/hb-ot-shape-closure
shrinking /nix/store/yi46m7s5i8g0qfvl0gb91p42ka9i1sa5-harfbuzz-1.8.8-dev/bin/hb-shape
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yi46m7s5i8g0qfvl0gb91p42ka9i1sa5-harfbuzz-1.8.8-dev/lib  /nix/store/yi46m7s5i8g0qfvl0gb91p42ka9i1sa5-harfbuzz-1.8.8-dev/bin
patching script interpreter paths in /nix/store/yi46m7s5i8g0qfvl0gb91p42ka9i1sa5-harfbuzz-1.8.8-dev
checking for references to /build in /nix/store/yi46m7s5i8g0qfvl0gb91p42ka9i1sa5-harfbuzz-1.8.8-dev...
```
