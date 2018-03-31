From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz-icu: 1.7.5 -> 1.7.6
Date: Sat, 31 Mar 2018 15:08:25 +0000
Message-ID: <38224.c377699546@nixpkgs.nixlore.dev>
In-Reply-To: <38224@nixpkgs.nixlore.dev>
References: <38224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38224#issuecomment-377699546
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38224&attempt_id=de22d485-e6f6-408f-8434-c2b06e5d08d7)

Attempted: harfbuzz-icu

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/pnpma65if8d7bvrj4ryqw393lqinnchg-harfbuzz-icu-1.7.6-dev
shrinking /nix/store/pnpma65if8d7bvrj4ryqw393lqinnchg-harfbuzz-icu-1.7.6-dev/bin/hb-ot-shape-closure
shrinking /nix/store/pnpma65if8d7bvrj4ryqw393lqinnchg-harfbuzz-icu-1.7.6-dev/bin/hb-subset
shrinking /nix/store/pnpma65if8d7bvrj4ryqw393lqinnchg-harfbuzz-icu-1.7.6-dev/bin/hb-shape
shrinking /nix/store/pnpma65if8d7bvrj4ryqw393lqinnchg-harfbuzz-icu-1.7.6-dev/bin/hb-view
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pnpma65if8d7bvrj4ryqw393lqinnchg-harfbuzz-icu-1.7.6-dev/lib  /nix/store/pnpma65if8d7bvrj4ryqw393lqinnchg-harfbuzz-icu-1.7.6-dev/bin
patching script interpreter paths in /nix/store/pnpma65if8d7bvrj4ryqw393lqinnchg-harfbuzz-icu-1.7.6-dev
checking for references to /build in /nix/store/pnpma65if8d7bvrj4ryqw393lqinnchg-harfbuzz-icu-1.7.6-dev...
/nix/store/x4r39xxkj0ipcjy17npjjnl563nrr03s-harfbuzz-icu-1.7.6
```
