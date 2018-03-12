From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clingo: fix URL
Date: Mon, 12 Mar 2018 17:07:54 +0000
Message-ID: <36871.c372387171@nixpkgs.nixlore.dev>
In-Reply-To: <36871@nixpkgs.nixlore.dev>
References: <36871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36871#issuecomment-372387171
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36871&attempt_id=d3ad9b9d-cd61-43a0-9179-62a78fac6b7a)

Attempted: clingo

Partial log (click to expand)
```
shrinking /nix/store/c3y6fh3b7mz3d7w0l22fc0nc80v4vf9k-clingo-5.2.2/bin/clingo
shrinking /nix/store/c3y6fh3b7mz3d7w0l22fc0nc80v4vf9k-clingo-5.2.2/bin/gringo
shrinking /nix/store/c3y6fh3b7mz3d7w0l22fc0nc80v4vf9k-clingo-5.2.2/bin/reify
shrinking /nix/store/c3y6fh3b7mz3d7w0l22fc0nc80v4vf9k-clingo-5.2.2/bin/clasp
shrinking /nix/store/c3y6fh3b7mz3d7w0l22fc0nc80v4vf9k-clingo-5.2.2/bin/lpconvert
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/c3y6fh3b7mz3d7w0l22fc0nc80v4vf9k-clingo-5.2.2/lib  /nix/store/c3y6fh3b7mz3d7w0l22fc0nc80v4vf9k-clingo-5.2.2/bin
patching script interpreter paths in /nix/store/c3y6fh3b7mz3d7w0l22fc0nc80v4vf9k-clingo-5.2.2
checking for references to /build in /nix/store/c3y6fh3b7mz3d7w0l22fc0nc80v4vf9k-clingo-5.2.2...
/nix/store/c3y6fh3b7mz3d7w0l22fc0nc80v4vf9k-clingo-5.2.2
```
