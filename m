From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: 2.3.0 -> 2.4.0
Date: Wed, 07 Mar 2018 00:45:56 +0000
Message-ID: <36400.c370982063@nixpkgs.nixlore.dev>
In-Reply-To: <36400@nixpkgs.nixlore.dev>
References: <36400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36400#issuecomment-370982063
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36400&attempt_id=8ce2358b-91e4-4fa2-9908-b25f9986cc18)

Partial log (click to expand)
```
shrinking /nix/store/h83i3b192fjxljamv7idydsk8mm9zxz8-radare2-2.4.0/lib/libr_asm.so.2.4.0
shrinking /nix/store/h83i3b192fjxljamv7idydsk8mm9zxz8-radare2-2.4.0/lib/libr_anal.so.2.4.0
gzipping man pages under /nix/store/h83i3b192fjxljamv7idydsk8mm9zxz8-radare2-2.4.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/h83i3b192fjxljamv7idydsk8mm9zxz8-radare2-2.4.0/lib  /nix/store/h83i3b192fjxljamv7idydsk8mm9zxz8-radare2-2.4.0/bin
patching script interpreter paths in /nix/store/h83i3b192fjxljamv7idydsk8mm9zxz8-radare2-2.4.0
/nix/store/h83i3b192fjxljamv7idydsk8mm9zxz8-radare2-2.4.0/bin/ragg2-cc: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/h83i3b192fjxljamv7idydsk8mm9zxz8-radare2-2.4.0/bin/r2pm: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/h83i3b192fjxljamv7idydsk8mm9zxz8-radare2-2.4.0...
/nix/store/h83i3b192fjxljamv7idydsk8mm9zxz8-radare2-2.4.0
```
