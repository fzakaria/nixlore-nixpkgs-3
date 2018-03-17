From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspino: fix build
Date: Sat, 17 Mar 2018 12:05:29 +0000
Message-ID: <36933.c373915155@nixpkgs.nixlore.dev>
In-Reply-To: <36933@nixpkgs.nixlore.dev>
References: <36933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36933#issuecomment-373915155
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36933&attempt_id=b7ab91db-9eb3-4daa-a561-211e7eb71a78)

Attempted: aspino

Partial log (click to expand)
```
shrinking /nix/store/s99gz35dkn0f513rbjk98qcn6fvm34c0-aspino-unstable-2017-03-09/bin/aspino
shrinking /nix/store/s99gz35dkn0f513rbjk98qcn6fvm34c0-aspino-unstable-2017-03-09/bin/fairino-bs
shrinking /nix/store/s99gz35dkn0f513rbjk98qcn6fvm34c0-aspino-unstable-2017-03-09/bin/maxino-2015-kdyn
shrinking /nix/store/s99gz35dkn0f513rbjk98qcn6fvm34c0-aspino-unstable-2017-03-09/bin/maxino-2015-k16
shrinking /nix/store/s99gz35dkn0f513rbjk98qcn6fvm34c0-aspino-unstable-2017-03-09/bin/fairino-ls
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/s99gz35dkn0f513rbjk98qcn6fvm34c0-aspino-unstable-2017-03-09/bin
patching script interpreter paths in /nix/store/s99gz35dkn0f513rbjk98qcn6fvm34c0-aspino-unstable-2017-03-09
checking for references to /build in /nix/store/s99gz35dkn0f513rbjk98qcn6fvm34c0-aspino-unstable-2017-03-09...
/nix/store/s99gz35dkn0f513rbjk98qcn6fvm34c0-aspino-unstable-2017-03-09
```
