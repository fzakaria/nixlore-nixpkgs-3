From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] racket-minimal: init at 6.12.0 (same as racket)
Date: Wed, 21 Feb 2018 11:37:57 +0000
Message-ID: <34801.c367299457@nixpkgs.nixlore.dev>
In-Reply-To: <34801@nixpkgs.nixlore.dev>
References: <34801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34801#issuecomment-367299457
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34801&attempt_id=927d2547-11f3-41c4-ac21-172cfd41f380)

Partial log (click to expand)
```
shrinking /nix/store/5cqcggd4937jg5qmvbhb4dw6vwa06m1y-racket-minimal-6.12/lib/racket/mzdyn3m.o
wrong ELF type
gzipping man pages under /nix/store/5cqcggd4937jg5qmvbhb4dw6vwa06m1y-racket-minimal-6.12/share/man/
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5cqcggd4937jg5qmvbhb4dw6vwa06m1y-racket-minimal-6.12/lib  /nix/store/5cqcggd4937jg5qmvbhb4dw6vwa06m1y-racket-minimal-6.12/bin 
patching script interpreter paths in /nix/store/5cqcggd4937jg5qmvbhb4dw6vwa06m1y-racket-minimal-6.12
/nix/store/5cqcggd4937jg5qmvbhb4dw6vwa06m1y-racket-minimal-6.12/bin/.raco-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-racket-minimal-6.12.drv-0 in /nix/store/5cqcggd4937jg5qmvbhb4dw6vwa06m1y-racket-minimal-6.12...
wrong ELF type
/nix/store/5cqcggd4937jg5qmvbhb4dw6vwa06m1y-racket-minimal-6.12
```
