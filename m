From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] radare2: 2.7.0 -> 2.8.0, radare2-cutter: 1.6 -> 1.7, refactor
Date: Wed, 08 Aug 2018 12:50:54 +0000
Message-ID: <44650.c411393806@nixpkgs.nixlore.dev>
In-Reply-To: <44650@nixpkgs.nixlore.dev>
References: <44650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44650#issuecomment-411393806
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44650&attempt_id=5a0305ae-b2b4-4cf2-8993-d59fb8412364)

Attempted: radare2, radare2-cutter

Partial log (click to expand)
```
shrinking /nix/store/vn2bzyhjgz1fbnk2afc5993msc7s2rvg-radare2-for-cutter-1.6/bin/rabin2
shrinking /nix/store/vn2bzyhjgz1fbnk2afc5993msc7s2rvg-radare2-for-cutter-1.6/bin/rarun2
gzipping man pages under /nix/store/vn2bzyhjgz1fbnk2afc5993msc7s2rvg-radare2-for-cutter-1.6/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vn2bzyhjgz1fbnk2afc5993msc7s2rvg-radare2-for-cutter-1.6/lib  /nix/store/vn2bzyhjgz1fbnk2afc5993msc7s2rvg-radare2-for-cutter-1.6/bin
patching script interpreter paths in /nix/store/vn2bzyhjgz1fbnk2afc5993msc7s2rvg-radare2-for-cutter-1.6
/nix/store/vn2bzyhjgz1fbnk2afc5993msc7s2rvg-radare2-for-cutter-1.6/bin/r2pm: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/vn2bzyhjgz1fbnk2afc5993msc7s2rvg-radare2-for-cutter-1.6...
cannot build derivation '/nix/store/9wlc2j1bm04ny15hxlnmh9z2k4ggd392-radare2-cutter-1.6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/9wlc2j1bm04ny15hxlnmh9z2k4ggd392-radare2-cutter-1.6.drv' failed
```
