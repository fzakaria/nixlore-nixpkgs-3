From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feedgnuplot: fix build
Date: Sun, 19 Aug 2018 18:18:23 +0000
Message-ID: <45338.c414145445@nixpkgs.nixlore.dev>
In-Reply-To: <45338@nixpkgs.nixlore.dev>
References: <45338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45338#issuecomment-414145445
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45338&attempt_id=5c9fee60-fd3b-4cb0-b648-95c4eb996a10)

Attempted: feedgnuplot

Partial log (click to expand)
```
install flags: SHELL=/nix/store/avxlkpsr36xpnsy0byq2c4vxk6sw157a-bash-4.4-p23/bin/bash pure_install
Manifying 1 pod document
Installing /nix/store/ava9ic92r99vka5mcmiw88q0nqb84clb-perl5.28.0-feedgnuplot-1.49/share/man/man1/feedgnuplot.1
Installing /nix/store/ava9ic92r99vka5mcmiw88q0nqb84clb-perl5.28.0-feedgnuplot-1.49/bin/feedgnuplot
post-installation fixup
gzipping man pages under /nix/store/ava9ic92r99vka5mcmiw88q0nqb84clb-perl5.28.0-feedgnuplot-1.49/share/man/
strip is /nix/store/bg39mxc401qqxgjasxfgardi6xl2ikmc-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ava9ic92r99vka5mcmiw88q0nqb84clb-perl5.28.0-feedgnuplot-1.49/lib  /nix/store/ava9ic92r99vka5mcmiw88q0nqb84clb-perl5.28.0-feedgnuplot-1.49/bin
patching script interpreter paths in /nix/store/ava9ic92r99vka5mcmiw88q0nqb84clb-perl5.28.0-feedgnuplot-1.49
/nix/store/ava9ic92r99vka5mcmiw88q0nqb84clb-perl5.28.0-feedgnuplot-1.49
```
