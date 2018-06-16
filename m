From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mgba: 0.6.1 -> 0.6.3
Date: Sat, 16 Jun 2018 13:49:55 +0000
Message-ID: <42090.c397813371@nixpkgs.nixlore.dev>
In-Reply-To: <42090@nixpkgs.nixlore.dev>
References: <42090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42090#issuecomment-397813371
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42090&attempt_id=d6cd0f78-cc45-4bca-adc0-31858aadff81)

Attempted: mgba

Partial log (click to expand)
```
shrinking /nix/store/fpi445gjwmpscknj6rkwqh48sajn9zwg-mgba-0.6.3/bin/mgba
shrinking /nix/store/fpi445gjwmpscknj6rkwqh48sajn9zwg-mgba-0.6.3/bin/mgba-qt
shrinking /nix/store/fpi445gjwmpscknj6rkwqh48sajn9zwg-mgba-0.6.3/lib/libmgba.so.0.6.1
gzipping man pages under /nix/store/fpi445gjwmpscknj6rkwqh48sajn9zwg-mgba-0.6.3/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fpi445gjwmpscknj6rkwqh48sajn9zwg-mgba-0.6.3/lib  /nix/store/fpi445gjwmpscknj6rkwqh48sajn9zwg-mgba-0.6.3/bin
patching script interpreter paths in /nix/store/fpi445gjwmpscknj6rkwqh48sajn9zwg-mgba-0.6.3
checking for references to /build in /nix/store/fpi445gjwmpscknj6rkwqh48sajn9zwg-mgba-0.6.3...
postPatchMkspecs
/nix/store/fpi445gjwmpscknj6rkwqh48sajn9zwg-mgba-0.6.3
```
