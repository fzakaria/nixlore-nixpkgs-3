From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlt: 6.8.0 -> 6.10.0
Date: Wed, 11 Jul 2018 09:12:45 +0000
Message-ID: <43331.c404100921@nixpkgs.nixlore.dev>
In-Reply-To: <43331@nixpkgs.nixlore.dev>
References: <43331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43331#issuecomment-404100921
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43331&attempt_id=6efbd7f9-9d96-400a-8c69-05af3d17a5b5)

Attempted: mlt

Partial log (click to expand)
```
shrinking /nix/store/fkf8z3cwncqmfqbq0fgb07cwdyhs939n-mlt-6.10.0/lib/mlt/libmltvideostab.so
shrinking /nix/store/fkf8z3cwncqmfqbq0fgb07cwdyhs939n-mlt-6.10.0/lib/mlt/libmltvmfx.so
shrinking /nix/store/fkf8z3cwncqmfqbq0fgb07cwdyhs939n-mlt-6.10.0/lib/mlt/libmltxine.so
shrinking /nix/store/fkf8z3cwncqmfqbq0fgb07cwdyhs939n-mlt-6.10.0/lib/mlt/libmltxml.so
shrinking /nix/store/fkf8z3cwncqmfqbq0fgb07cwdyhs939n-mlt-6.10.0/bin/.melt-wrapped
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fkf8z3cwncqmfqbq0fgb07cwdyhs939n-mlt-6.10.0/lib  /nix/store/fkf8z3cwncqmfqbq0fgb07cwdyhs939n-mlt-6.10.0/bin
patching script interpreter paths in /nix/store/fkf8z3cwncqmfqbq0fgb07cwdyhs939n-mlt-6.10.0
checking for references to /build in /nix/store/fkf8z3cwncqmfqbq0fgb07cwdyhs939n-mlt-6.10.0...
/nix/store/fkf8z3cwncqmfqbq0fgb07cwdyhs939n-mlt-6.10.0
```
