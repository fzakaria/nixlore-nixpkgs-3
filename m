From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-terminal: 1.20.0 -> 1.20.1
Date: Sun, 24 Jun 2018 04:36:42 +0000
Message-ID: <42485.c399728401@nixpkgs.nixlore.dev>
In-Reply-To: <42485@nixpkgs.nixlore.dev>
References: <42485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42485#issuecomment-399728401
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42485&attempt_id=da6b16ba-dafc-4772-aea6-8520af70c4dc)

Attempted: mate.mate-terminal

Partial log (click to expand)
```
Wrapping program /nix/store/wvb8wx63jxy4hg6avjg17h96zibr0ixn-mate-terminal-1.20.1/bin/mate-terminal
shrinking RPATHs of ELF executables and libraries in /nix/store/wvb8wx63jxy4hg6avjg17h96zibr0ixn-mate-terminal-1.20.1
shrinking /nix/store/wvb8wx63jxy4hg6avjg17h96zibr0ixn-mate-terminal-1.20.1/bin/.mate-terminal-wrapped
gzipping man pages under /nix/store/wvb8wx63jxy4hg6avjg17h96zibr0ixn-mate-terminal-1.20.1/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wvb8wx63jxy4hg6avjg17h96zibr0ixn-mate-terminal-1.20.1/bin
patching script interpreter paths in /nix/store/wvb8wx63jxy4hg6avjg17h96zibr0ixn-mate-terminal-1.20.1
/nix/store/wvb8wx63jxy4hg6avjg17h96zibr0ixn-mate-terminal-1.20.1/bin/.mate-terminal.wrapper-wrapped: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/9g5v9c8dkwm6w9jjc89xabxsmsya9hx2-perl-5.24.3/bin/perl -w"
checking for references to /build in /nix/store/wvb8wx63jxy4hg6avjg17h96zibr0ixn-mate-terminal-1.20.1...
/nix/store/wvb8wx63jxy4hg6avjg17h96zibr0ixn-mate-terminal-1.20.1
```
