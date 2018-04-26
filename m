From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmwaw: 0.3.13 -> 0.3.14
Date: Thu, 26 Apr 2018 11:09:44 +0000
Message-ID: <39535.c384601541@nixpkgs.nixlore.dev>
In-Reply-To: <39535@nixpkgs.nixlore.dev>
References: <39535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39535#issuecomment-384601541
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39535&attempt_id=8f6f0b20-07c2-4aee-80b2-5ebf4c545f8f)

Attempted: libmwaw

Partial log (click to expand)
```
shrinking /nix/store/0rz4sv2gw5qf641lvgs4xarxgwysdr1b-libmwaw-0.3.14/bin/mwaw2html
shrinking /nix/store/0rz4sv2gw5qf641lvgs4xarxgwysdr1b-libmwaw-0.3.14/bin/mwaw2csv
shrinking /nix/store/0rz4sv2gw5qf641lvgs4xarxgwysdr1b-libmwaw-0.3.14/bin/mwawZip
shrinking /nix/store/0rz4sv2gw5qf641lvgs4xarxgwysdr1b-libmwaw-0.3.14/bin/mwawFile
shrinking /nix/store/0rz4sv2gw5qf641lvgs4xarxgwysdr1b-libmwaw-0.3.14/lib/libmwaw-0.3.so.3.0.14
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0rz4sv2gw5qf641lvgs4xarxgwysdr1b-libmwaw-0.3.14/lib  /nix/store/0rz4sv2gw5qf641lvgs4xarxgwysdr1b-libmwaw-0.3.14/bin
patching script interpreter paths in /nix/store/0rz4sv2gw5qf641lvgs4xarxgwysdr1b-libmwaw-0.3.14
checking for references to /build in /nix/store/0rz4sv2gw5qf641lvgs4xarxgwysdr1b-libmwaw-0.3.14...
/nix/store/0rz4sv2gw5qf641lvgs4xarxgwysdr1b-libmwaw-0.3.14
```
