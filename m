From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] txt2man: 1.5.6 -> 1.6.0
Date: Thu, 29 Mar 2018 15:04:04 +0000
Message-ID: <38044.c377265128@nixpkgs.nixlore.dev>
In-Reply-To: <38044@nixpkgs.nixlore.dev>
References: <38044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38044#issuecomment-377265128
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38044&attempt_id=30c179a3-947b-4e4a-af46-17fc93a3f128)

Attempted: txt2man

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/vydx2fidxsxrqm9kanw76gbb8fp4imaz-txt2man-1.6.0
gzipping man pages under /nix/store/vydx2fidxsxrqm9kanw76gbb8fp4imaz-txt2man-1.6.0/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vydx2fidxsxrqm9kanw76gbb8fp4imaz-txt2man-1.6.0/bin
patching script interpreter paths in /nix/store/vydx2fidxsxrqm9kanw76gbb8fp4imaz-txt2man-1.6.0
/nix/store/vydx2fidxsxrqm9kanw76gbb8fp4imaz-txt2man-1.6.0/bin/txt2man: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/vydx2fidxsxrqm9kanw76gbb8fp4imaz-txt2man-1.6.0/bin/bookman: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/vydx2fidxsxrqm9kanw76gbb8fp4imaz-txt2man-1.6.0/bin/src2man: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-txt2man-1.6.0.drv-0 in /nix/store/vydx2fidxsxrqm9kanw76gbb8fp4imaz-txt2man-1.6.0...
/nix/store/vydx2fidxsxrqm9kanw76gbb8fp4imaz-txt2man-1.6.0
```
