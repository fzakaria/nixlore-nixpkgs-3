From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 1.4.5 -> 1.5
Date: Thu, 12 Jul 2018 20:40:15 +0000
Message-ID: <43414.c404643473@nixpkgs.nixlore.dev>
In-Reply-To: <43414@nixpkgs.nixlore.dev>
References: <43414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43414#issuecomment-404643473
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43414&attempt_id=8d78277c-0731-47e6-ba08-1211c44183c1)

Attempted: mosquitto

Partial log (click to expand)
```
shrinking /nix/store/qnsnw7vkz0dhj2yypa4bp3xwx7sgnic0-mosquitto-1.5/bin/mosquitto_pub
shrinking /nix/store/qnsnw7vkz0dhj2yypa4bp3xwx7sgnic0-mosquitto-1.5/lib/libmosquittopp.so.1
shrinking /nix/store/qnsnw7vkz0dhj2yypa4bp3xwx7sgnic0-mosquitto-1.5/lib/libmosquitto.so.1
gzipping man pages under /nix/store/qnsnw7vkz0dhj2yypa4bp3xwx7sgnic0-mosquitto-1.5/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qnsnw7vkz0dhj2yypa4bp3xwx7sgnic0-mosquitto-1.5/lib  /nix/store/qnsnw7vkz0dhj2yypa4bp3xwx7sgnic0-mosquitto-1.5/bin  /nix/store/qnsnw7vkz0dhj2yypa4bp3xwx7sgnic0-mosquitto-1.5/sbin
patching script interpreter paths in /nix/store/qnsnw7vkz0dhj2yypa4bp3xwx7sgnic0-mosquitto-1.5
checking for references to /build in /nix/store/qnsnw7vkz0dhj2yypa4bp3xwx7sgnic0-mosquitto-1.5...
moving /nix/store/qnsnw7vkz0dhj2yypa4bp3xwx7sgnic0-mosquitto-1.5/sbin/* to /nix/store/qnsnw7vkz0dhj2yypa4bp3xwx7sgnic0-mosquitto-1.5/bin
/nix/store/qnsnw7vkz0dhj2yypa4bp3xwx7sgnic0-mosquitto-1.5
```
