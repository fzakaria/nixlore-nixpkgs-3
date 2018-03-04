From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: 1.7.1 -> 1.7.5
Date: Sun, 04 Mar 2018 22:41:54 +0000
Message-ID: <36315.c370271221@nixpkgs.nixlore.dev>
In-Reply-To: <36315@nixpkgs.nixlore.dev>
References: <36315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36315#issuecomment-370271221
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36315&attempt_id=c476d3b8-1311-4fcc-9e24-98e5b233e151)

Partial log (click to expand)
```
post-installation fixup
Removing /nix/store/4g0d7hspxacd8kb3byhsnrpans5rjmi2-harfbuzz-1.7.5/share/gtk-doc
Removing empty /nix/store/4g0d7hspxacd8kb3byhsnrpans5rjmi2-harfbuzz-1.7.5/share/ and (possibly) its parents
Patching '/nix/store/13ng8pzs4sh3sqf9zs94gd7cam12nj17-harfbuzz-1.7.5-dev/lib/pkgconfig/harfbuzz.pc' includedir to output /nix/store/13ng8pzs4sh3sqf9zs94gd7cam12nj17-harfbuzz-1.7.5-dev
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4g0d7hspxacd8kb3byhsnrpans5rjmi2-harfbuzz-1.7.5/lib
patching script interpreter paths in /nix/store/4g0d7hspxacd8kb3byhsnrpans5rjmi2-harfbuzz-1.7.5
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/13ng8pzs4sh3sqf9zs94gd7cam12nj17-harfbuzz-1.7.5-dev/lib  /nix/store/13ng8pzs4sh3sqf9zs94gd7cam12nj17-harfbuzz-1.7.5-dev/bin
patching script interpreter paths in /nix/store/13ng8pzs4sh3sqf9zs94gd7cam12nj17-harfbuzz-1.7.5-dev
```
