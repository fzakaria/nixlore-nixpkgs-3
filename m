From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz-icu: 1.8.1 -> 1.8.2
Date: Wed, 11 Jul 2018 21:35:01 +0000
Message-ID: <43340.c404317867@nixpkgs.nixlore.dev>
In-Reply-To: <43340@nixpkgs.nixlore.dev>
References: <43340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43340#issuecomment-404317867
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43340&attempt_id=f4313cc8-02d4-4e97-a8e0-ec46b75543be)

Attempted: harfbuzz-icu

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/a5ac8qr1x6gdjp6c8f6fcjczzk495scm-harfbuzz-icu-1.8.2-dev
shrinking /nix/store/a5ac8qr1x6gdjp6c8f6fcjczzk495scm-harfbuzz-icu-1.8.2-dev/bin/hb-ot-shape-closure
shrinking /nix/store/a5ac8qr1x6gdjp6c8f6fcjczzk495scm-harfbuzz-icu-1.8.2-dev/bin/hb-subset
shrinking /nix/store/a5ac8qr1x6gdjp6c8f6fcjczzk495scm-harfbuzz-icu-1.8.2-dev/bin/hb-shape
shrinking /nix/store/a5ac8qr1x6gdjp6c8f6fcjczzk495scm-harfbuzz-icu-1.8.2-dev/bin/hb-view
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a5ac8qr1x6gdjp6c8f6fcjczzk495scm-harfbuzz-icu-1.8.2-dev/lib  /nix/store/a5ac8qr1x6gdjp6c8f6fcjczzk495scm-harfbuzz-icu-1.8.2-dev/bin
patching script interpreter paths in /nix/store/a5ac8qr1x6gdjp6c8f6fcjczzk495scm-harfbuzz-icu-1.8.2-dev
checking for references to /build in /nix/store/a5ac8qr1x6gdjp6c8f6fcjczzk495scm-harfbuzz-icu-1.8.2-dev...
/nix/store/zch21s148zb4388msl8r01hczdgpx4kv-harfbuzz-icu-1.8.2
```
