From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radare2: 2.2.0 -> 2.3.0
Date: Sun, 18 Feb 2018 21:28:01 +0000
Message-ID: <35146.c366549254@nixpkgs.nixlore.dev>
In-Reply-To: <35146@nixpkgs.nixlore.dev>
References: <35146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35146#issuecomment-366549254
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35146&attempt_id=a43065c0-78d4-4bea-9dce-7b1fa1143f44)

Partial log (click to expand)
```
shrinking /nix/store/qmijcmga7ilswwx6apdd6qvnp044f6bk-radare2-2.3.0/bin/ragg2
shrinking /nix/store/qmijcmga7ilswwx6apdd6qvnp044f6bk-radare2-2.3.0/bin/r2agent
gzipping man pages under /nix/store/qmijcmga7ilswwx6apdd6qvnp044f6bk-radare2-2.3.0/share/man/
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qmijcmga7ilswwx6apdd6qvnp044f6bk-radare2-2.3.0/lib  /nix/store/qmijcmga7ilswwx6apdd6qvnp044f6bk-radare2-2.3.0/bin
patching script interpreter paths in /nix/store/qmijcmga7ilswwx6apdd6qvnp044f6bk-radare2-2.3.0
/nix/store/qmijcmga7ilswwx6apdd6qvnp044f6bk-radare2-2.3.0/bin/r2pm: interpreter directive changed from "/bin/sh" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/sh"
/nix/store/qmijcmga7ilswwx6apdd6qvnp044f6bk-radare2-2.3.0/bin/ragg2-cc: interpreter directive changed from "/bin/sh" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/qmijcmga7ilswwx6apdd6qvnp044f6bk-radare2-2.3.0...
/nix/store/qmijcmga7ilswwx6apdd6qvnp044f6bk-radare2-2.3.0
```
