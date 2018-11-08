From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add licenses
Date: Thu, 08 Nov 2018 20:22:15 +0000
Message-ID: <49937.c437142409@nixpkgs.nixlore.dev>
In-Reply-To: <49937@nixpkgs.nixlore.dev>
References: <49937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49937#issuecomment-437142409
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49937&attempt_id=1d89dedf-a586-4f4d-87c0-fc8c83d18125)

Attempted: cwebbin, eggdbus, ltrace, parse-cli-bin, peg, tie, tradcpp, xcbuild

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/b1d8vksv46nvqhaa3cqh1zbgnyy6ndpr-eggdbus-0.6
shrinking /nix/store/b1d8vksv46nvqhaa3cqh1zbgnyy6ndpr-eggdbus-0.6/bin/eggdbus-binding-tool
shrinking /nix/store/b1d8vksv46nvqhaa3cqh1zbgnyy6ndpr-eggdbus-0.6/bin/eggdbus-glib-genmarshal
shrinking /nix/store/b1d8vksv46nvqhaa3cqh1zbgnyy6ndpr-eggdbus-0.6/lib/libeggdbus-1.so.0.0.0
gzipping man pages under /nix/store/b1d8vksv46nvqhaa3cqh1zbgnyy6ndpr-eggdbus-0.6/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b1d8vksv46nvqhaa3cqh1zbgnyy6ndpr-eggdbus-0.6/lib  /nix/store/b1d8vksv46nvqhaa3cqh1zbgnyy6ndpr-eggdbus-0.6/bin
patching script interpreter paths in /nix/store/b1d8vksv46nvqhaa3cqh1zbgnyy6ndpr-eggdbus-0.6
checking for references to /build in /nix/store/b1d8vksv46nvqhaa3cqh1zbgnyy6ndpr-eggdbus-0.6...
error: build of '/nix/store/q572yxkiv3mf4znhs4if2cicp6lvh8ay-ltrace-0.7.3.drv' failed
```
