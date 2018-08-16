From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: 333 -> 335
Date: Thu, 16 Aug 2018 17:42:39 +0000
Message-ID: <45120.c413627611@nixpkgs.nixlore.dev>
In-Reply-To: <45120@nixpkgs.nixlore.dev>
References: <45120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45120#issuecomment-413627611
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45120&attempt_id=96bceb63-cd39-4042-bfe8-442c3ce2f182)

Attempted: xterm

Partial log (click to expand)
```
shrinking /nix/store/fxh2fa12y33kwhf757x1h0gsf4ir5q4s-xterm-335/bin/.xterm-wrapped
shrinking /nix/store/fxh2fa12y33kwhf757x1h0gsf4ir5q4s-xterm-335/bin/.resize-wrapped
gzipping man pages under /nix/store/fxh2fa12y33kwhf757x1h0gsf4ir5q4s-xterm-335/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fxh2fa12y33kwhf757x1h0gsf4ir5q4s-xterm-335/lib  /nix/store/fxh2fa12y33kwhf757x1h0gsf4ir5q4s-xterm-335/bin
patching script interpreter paths in /nix/store/fxh2fa12y33kwhf757x1h0gsf4ir5q4s-xterm-335
/nix/store/fxh2fa12y33kwhf757x1h0gsf4ir5q4s-xterm-335/bin/.uxterm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/fxh2fa12y33kwhf757x1h0gsf4ir5q4s-xterm-335/bin/.koi8rxterm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/fxh2fa12y33kwhf757x1h0gsf4ir5q4s-xterm-335...
/nix/store/fxh2fa12y33kwhf757x1h0gsf4ir5q4s-xterm-335
```
