From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texinfo: fix for the new perl
Date: Wed, 05 Sep 2018 18:51:49 +0000
Message-ID: <46075.c418841028@nixpkgs.nixlore.dev>
In-Reply-To: <46075@nixpkgs.nixlore.dev>
References: <46075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46075#issuecomment-418841028
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46075&attempt_id=489ef341-dfe6-4e04-8393-bf7e43db7d0a)

Attempted: texinfo, texinfoInteractive

Partial log (click to expand)
```
shrinking /nix/store/lp3ihw90j5d29blwxp9cf3y80s07flky-texinfo-interactive-6.5/lib/texinfo/XSParagraph.so
gzipping man pages under /nix/store/lp3ihw90j5d29blwxp9cf3y80s07flky-texinfo-interactive-6.5/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lp3ihw90j5d29blwxp9cf3y80s07flky-texinfo-interactive-6.5/lib  /nix/store/lp3ihw90j5d29blwxp9cf3y80s07flky-texinfo-interactive-6.5/bin
patching script interpreter paths in /nix/store/lp3ihw90j5d29blwxp9cf3y80s07flky-texinfo-interactive-6.5
/nix/store/lp3ihw90j5d29blwxp9cf3y80s07flky-texinfo-interactive-6.5/bin/texi2pdf: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/lp3ihw90j5d29blwxp9cf3y80s07flky-texinfo-interactive-6.5/bin/texindex: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/lp3ihw90j5d29blwxp9cf3y80s07flky-texinfo-interactive-6.5/bin/pdftexi2dvi: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/lp3ihw90j5d29blwxp9cf3y80s07flky-texinfo-interactive-6.5/bin/texi2dvi: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/lp3ihw90j5d29blwxp9cf3y80s07flky-texinfo-interactive-6.5...
```
