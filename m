From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multi-ghc-travis: db63eb7f2ea -> 05926968f17
Date: Mon, 18 Jun 2018 20:09:10 +0000
Message-ID: <42171.c398179326@nixpkgs.nixlore.dev>
In-Reply-To: <42171@nixpkgs.nixlore.dev>
References: <42171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42171#issuecomment-398179326
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42171&attempt_id=7ed8595b-51cf-4388-9b99-4531cfdf1d97)

Attempted: haskell.packages.ghc822.multi-ghc-travis, haskell.packages.ghc843.multi-ghc-travis

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/qckwj4q1q95jidbj0ck95c41f498nf0f-haskell-ci-0/lib  /nix/store/qckwj4q1q95jidbj0ck95c41f498nf0f-haskell-ci-0/bin
patching script interpreter paths in /nix/store/qckwj4q1q95jidbj0ck95c41f498nf0f-haskell-ci-0
checking for references to /build in /nix/store/qckwj4q1q95jidbj0ck95c41f498nf0f-haskell-ci-0...
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/3szrdry3wf5lpgcrmgrj8gfaqw8q9ww3-haskell-ci-0-doc
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/3szrdry3wf5lpgcrmgrj8gfaqw8q9ww3-haskell-ci-0-doc
checking for references to /build in /nix/store/3szrdry3wf5lpgcrmgrj8gfaqw8q9ww3-haskell-ci-0-doc...
/nix/store/7fb8n4bzp62hya2vp0r9yh5hhin8ix2b-haskell-ci-0
/nix/store/qckwj4q1q95jidbj0ck95c41f498nf0f-haskell-ci-0
```
