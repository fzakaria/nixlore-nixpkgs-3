From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] racket-minimal: init at 6.12.0 (same as racket)
Date: Wed, 21 Feb 2018 11:52:56 +0000
Message-ID: <34801.c367302827@nixpkgs.nixlore.dev>
In-Reply-To: <34801@nixpkgs.nixlore.dev>
References: <34801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34801#issuecomment-367302827
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34801&attempt_id=d3cc5646-e386-4050-a12d-7a8a98accadb)

Partial log (click to expand)
```
shrinking /nix/store/ckll6pqnnn1r6kasbsdwcaxbx5hmvvs5-racket-minimal-6.12/lib/racket/starter
shrinking /nix/store/ckll6pqnnn1r6kasbsdwcaxbx5hmvvs5-racket-minimal-6.12/bin/.racket-wrapped
gzipping man pages under /nix/store/ckll6pqnnn1r6kasbsdwcaxbx5hmvvs5-racket-minimal-6.12/share/man/
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ckll6pqnnn1r6kasbsdwcaxbx5hmvvs5-racket-minimal-6.12/lib  /nix/store/ckll6pqnnn1r6kasbsdwcaxbx5hmvvs5-racket-minimal-6.12/bin
patching script interpreter paths in /nix/store/ckll6pqnnn1r6kasbsdwcaxbx5hmvvs5-racket-minimal-6.12
/nix/store/ckll6pqnnn1r6kasbsdwcaxbx5hmvvs5-racket-minimal-6.12/bin/.raco-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/shjmvsnwrlg7rd8m0kzgpygqq4if312z-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/ckll6pqnnn1r6kasbsdwcaxbx5hmvvs5-racket-minimal-6.12...
wrong ELF type
/nix/store/ckll6pqnnn1r6kasbsdwcaxbx5hmvvs5-racket-minimal-6.12
```
