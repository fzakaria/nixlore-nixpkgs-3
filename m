From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mgba: 0.6.1 -> 0.6.3
Date: Sat, 16 Jun 2018 14:36:45 +0000
Message-ID: <42090.c397816508@nixpkgs.nixlore.dev>
In-Reply-To: <42090@nixpkgs.nixlore.dev>
References: <42090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42090#issuecomment-397816508
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42090&attempt_id=149a6fbc-c5f9-49f5-bc68-aa844739cded)

Attempted: mgba

Partial log (click to expand)
```
shrinking /nix/store/s01frflb6vyhvqgmlmj6y31ha1ymx6w8-mgba-0.6.3/bin/mgba-qt
shrinking /nix/store/s01frflb6vyhvqgmlmj6y31ha1ymx6w8-mgba-0.6.3/bin/mgba
shrinking /nix/store/s01frflb6vyhvqgmlmj6y31ha1ymx6w8-mgba-0.6.3/lib/libmgba.so.0.6.1
gzipping man pages under /nix/store/s01frflb6vyhvqgmlmj6y31ha1ymx6w8-mgba-0.6.3/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s01frflb6vyhvqgmlmj6y31ha1ymx6w8-mgba-0.6.3/lib  /nix/store/s01frflb6vyhvqgmlmj6y31ha1ymx6w8-mgba-0.6.3/bin
patching script interpreter paths in /nix/store/s01frflb6vyhvqgmlmj6y31ha1ymx6w8-mgba-0.6.3
checking for references to /build in /nix/store/s01frflb6vyhvqgmlmj6y31ha1ymx6w8-mgba-0.6.3...
postPatchMkspecs
/nix/store/s01frflb6vyhvqgmlmj6y31ha1ymx6w8-mgba-0.6.3
```
