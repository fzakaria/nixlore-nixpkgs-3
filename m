From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] frescobaldi: 2.0.16 -> 3.0.0; fix build
Date: Sat, 31 Mar 2018 11:38:22 +0000
Message-ID: <38028.c377686923@nixpkgs.nixlore.dev>
In-Reply-To: <38028@nixpkgs.nixlore.dev>
References: <38028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38028#issuecomment-377686923
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38028&attempt_id=e50d5c47-41db-4304-9b7c-0935ca8f8537)

Attempted: frescobaldi

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/24y6g5g850j4bwbjmbmq5mncapynq999-frescobaldi-3.0.0
gzipping man pages under /nix/store/24y6g5g850j4bwbjmbmq5mncapynq999-frescobaldi-3.0.0/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/24y6g5g850j4bwbjmbmq5mncapynq999-frescobaldi-3.0.0/lib  /nix/store/24y6g5g850j4bwbjmbmq5mncapynq999-frescobaldi-3.0.0/bin
patching script interpreter paths in /nix/store/24y6g5g850j4bwbjmbmq5mncapynq999-frescobaldi-3.0.0
checking for references to /build in /nix/store/24y6g5g850j4bwbjmbmq5mncapynq999-frescobaldi-3.0.0...
wrapping `/nix/store/24y6g5g850j4bwbjmbmq5mncapynq999-frescobaldi-3.0.0/bin/frescobaldi'...
postPatchMkspecs
```
