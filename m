From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket-minimal: build on darwin
Date: Wed, 21 Feb 2018 19:14:25 +0000
Message-ID: <35285.c367437670@nixpkgs.nixlore.dev>
In-Reply-To: <35285@nixpkgs.nixlore.dev>
References: <35285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35285#issuecomment-367437670
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35285&attempt_id=d7b0ec5c-e12e-4f99-b3dc-8de5f2135e76)

Partial log (click to expand)
```
shrinking /nix/store/7v26yfzgjys8130jqprvnhcdxr5dd6n9-racket-minimal-6.12/lib/racket/mzdyn3m.o
wrong ELF type
gzipping man pages under /nix/store/7v26yfzgjys8130jqprvnhcdxr5dd6n9-racket-minimal-6.12/share/man/
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7v26yfzgjys8130jqprvnhcdxr5dd6n9-racket-minimal-6.12/lib  /nix/store/7v26yfzgjys8130jqprvnhcdxr5dd6n9-racket-minimal-6.12/bin 
patching script interpreter paths in /nix/store/7v26yfzgjys8130jqprvnhcdxr5dd6n9-racket-minimal-6.12
/nix/store/7v26yfzgjys8130jqprvnhcdxr5dd6n9-racket-minimal-6.12/bin/.raco-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-racket-minimal-6.12.drv-0 in /nix/store/7v26yfzgjys8130jqprvnhcdxr5dd6n9-racket-minimal-6.12...
wrong ELF type
/nix/store/7v26yfzgjys8130jqprvnhcdxr5dd6n9-racket-minimal-6.12
```
