From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-terminal: 1.20.1 -> 1.21.0
Date: Sun, 08 Jul 2018 05:42:02 +0000
Message-ID: <43180.c403264177@nixpkgs.nixlore.dev>
In-Reply-To: <43180@nixpkgs.nixlore.dev>
References: <43180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43180#issuecomment-403264177
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43180&attempt_id=a0447284-d05b-456e-8f21-3f1bccfdc693)

Attempted: mate.mate-terminal

Partial log (click to expand)
```
Wrapping program /nix/store/19jvbp2cywadzqjmhmlgh9118232a35n-mate-terminal-1.21.0/bin/mate-terminal
shrinking RPATHs of ELF executables and libraries in /nix/store/19jvbp2cywadzqjmhmlgh9118232a35n-mate-terminal-1.21.0
shrinking /nix/store/19jvbp2cywadzqjmhmlgh9118232a35n-mate-terminal-1.21.0/bin/.mate-terminal-wrapped
gzipping man pages under /nix/store/19jvbp2cywadzqjmhmlgh9118232a35n-mate-terminal-1.21.0/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/19jvbp2cywadzqjmhmlgh9118232a35n-mate-terminal-1.21.0/bin
patching script interpreter paths in /nix/store/19jvbp2cywadzqjmhmlgh9118232a35n-mate-terminal-1.21.0
/nix/store/19jvbp2cywadzqjmhmlgh9118232a35n-mate-terminal-1.21.0/bin/.mate-terminal.wrapper-wrapped: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/9g5v9c8dkwm6w9jjc89xabxsmsya9hx2-perl-5.24.3/bin/perl -w"
checking for references to /build in /nix/store/19jvbp2cywadzqjmhmlgh9118232a35n-mate-terminal-1.21.0...
/nix/store/19jvbp2cywadzqjmhmlgh9118232a35n-mate-terminal-1.21.0
```
