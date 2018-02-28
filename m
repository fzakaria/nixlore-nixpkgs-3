From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] padthv1: 0.8.5 -> 0.8.6
Date: Wed, 28 Feb 2018 10:47:49 +0000
Message-ID: <35946.c369201338@nixpkgs.nixlore.dev>
In-Reply-To: <35946@nixpkgs.nixlore.dev>
References: <35946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35946#issuecomment-369201338
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35946&attempt_id=3faa56dd-eb33-4a83-835a-84c39a4c4c2f)

Partial log (click to expand)
```
shrinking /nix/store/pvkwxv0ndiw3q5k6zyyxclzgrnbvzrfx-padthv1-0.8.6/lib/lv2/padthv1.lv2/padthv1.so
shrinking /nix/store/pvkwxv0ndiw3q5k6zyyxclzgrnbvzrfx-padthv1-0.8.6/lib/libpadthv1_ui.so.0.8.6
shrinking /nix/store/pvkwxv0ndiw3q5k6zyyxclzgrnbvzrfx-padthv1-0.8.6/lib/libpadthv1.so.0.8.6
gzipping man pages under /nix/store/pvkwxv0ndiw3q5k6zyyxclzgrnbvzrfx-padthv1-0.8.6/share/man/
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pvkwxv0ndiw3q5k6zyyxclzgrnbvzrfx-padthv1-0.8.6/lib  /nix/store/pvkwxv0ndiw3q5k6zyyxclzgrnbvzrfx-padthv1-0.8.6/bin
patching script interpreter paths in /nix/store/pvkwxv0ndiw3q5k6zyyxclzgrnbvzrfx-padthv1-0.8.6
checking for references to /build in /nix/store/pvkwxv0ndiw3q5k6zyyxclzgrnbvzrfx-padthv1-0.8.6...
postPatchMkspecs
/nix/store/pvkwxv0ndiw3q5k6zyyxclzgrnbvzrfx-padthv1-0.8.6
```
