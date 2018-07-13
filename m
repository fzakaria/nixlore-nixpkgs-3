From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomacs: 3.10.0 -> 3.10.2
Date: Fri, 13 Jul 2018 08:08:47 +0000
Message-ID: <43465.c404759832@nixpkgs.nixlore.dev>
In-Reply-To: <43465@nixpkgs.nixlore.dev>
References: <43465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43465#issuecomment-404759832
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43465&attempt_id=37296f5e-e70b-4dce-bdf8-8c14301800d4)

Attempted: nomacs

Partial log (click to expand)
```
shrinking /nix/store/6inib06bmwy33g4ih6ala4xgy0d0lwgf-nomacs-3.10.2/lib/libnomacsCore.so.3.10.0
shrinking /nix/store/6inib06bmwy33g4ih6ala4xgy0d0lwgf-nomacs-3.10.2/bin/.nomacs-wrapped
gzipping man pages under /nix/store/6inib06bmwy33g4ih6ala4xgy0d0lwgf-nomacs-3.10.2/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6inib06bmwy33g4ih6ala4xgy0d0lwgf-nomacs-3.10.2/lib  /nix/store/6inib06bmwy33g4ih6ala4xgy0d0lwgf-nomacs-3.10.2/bin
patching script interpreter paths in /nix/store/6inib06bmwy33g4ih6ala4xgy0d0lwgf-nomacs-3.10.2
checking for references to /build in /nix/store/6inib06bmwy33g4ih6ala4xgy0d0lwgf-nomacs-3.10.2...
postPatchMkspecs
postPatchMkspecs
/nix/store/6inib06bmwy33g4ih6ala4xgy0d0lwgf-nomacs-3.10.2
```
