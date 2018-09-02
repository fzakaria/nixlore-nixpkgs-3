From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket-minimal: fix hash
Date: Sun, 02 Sep 2018 19:09:01 +0000
Message-ID: <45952.c417953003@nixpkgs.nixlore.dev>
In-Reply-To: <45952@nixpkgs.nixlore.dev>
References: <45952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45952#issuecomment-417953003
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45952&attempt_id=c1823c49-dcc2-4b91-a3c6-358692077454)

Attempted: racket-minimal

Partial log (click to expand)
```
shrinking /nix/store/95k3gmkv77v03gkk0nch3y2f1byq6qnz-racket-minimal-7.0/lib/racket/gracket
shrinking /nix/store/95k3gmkv77v03gkk0nch3y2f1byq6qnz-racket-minimal-7.0/bin/.racket-wrapped
gzipping man pages under /nix/store/95k3gmkv77v03gkk0nch3y2f1byq6qnz-racket-minimal-7.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/95k3gmkv77v03gkk0nch3y2f1byq6qnz-racket-minimal-7.0/lib  /nix/store/95k3gmkv77v03gkk0nch3y2f1byq6qnz-racket-minimal-7.0/bin
patching script interpreter paths in /nix/store/95k3gmkv77v03gkk0nch3y2f1byq6qnz-racket-minimal-7.0
/nix/store/95k3gmkv77v03gkk0nch3y2f1byq6qnz-racket-minimal-7.0/bin/.raco-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/95k3gmkv77v03gkk0nch3y2f1byq6qnz-racket-minimal-7.0...
wrong ELF type
/nix/store/95k3gmkv77v03gkk0nch3y2f1byq6qnz-racket-minimal-7.0
```
