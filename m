From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: 333 -> 335
Date: Thu, 16 Aug 2018 17:41:04 +0000
Message-ID: <45120.c413627133@nixpkgs.nixlore.dev>
In-Reply-To: <45120@nixpkgs.nixlore.dev>
References: <45120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45120#issuecomment-413627133
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45120&attempt_id=916fcb51-6fd3-4387-bc0f-b3ca60f1a0cf)

Attempted: xterm

Partial log (click to expand)
```
shrinking /nix/store/shif9zi1fmgabm48zqgfq9jhcbvd4is0-xterm-335/bin/.resize-wrapped
shrinking /nix/store/shif9zi1fmgabm48zqgfq9jhcbvd4is0-xterm-335/bin/.xterm-wrapped
gzipping man pages under /nix/store/shif9zi1fmgabm48zqgfq9jhcbvd4is0-xterm-335/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/shif9zi1fmgabm48zqgfq9jhcbvd4is0-xterm-335/lib  /nix/store/shif9zi1fmgabm48zqgfq9jhcbvd4is0-xterm-335/bin
patching script interpreter paths in /nix/store/shif9zi1fmgabm48zqgfq9jhcbvd4is0-xterm-335
/nix/store/shif9zi1fmgabm48zqgfq9jhcbvd4is0-xterm-335/bin/.koi8rxterm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/shif9zi1fmgabm48zqgfq9jhcbvd4is0-xterm-335/bin/.uxterm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/shif9zi1fmgabm48zqgfq9jhcbvd4is0-xterm-335...
/nix/store/shif9zi1fmgabm48zqgfq9jhcbvd4is0-xterm-335
```
