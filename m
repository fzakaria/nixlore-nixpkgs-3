From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polyml56: 5.6 -> 5.7.1
Date: Sun, 18 Mar 2018 18:38:18 +0000
Message-ID: <37320.c374030347@nixpkgs.nixlore.dev>
In-Reply-To: <37320@nixpkgs.nixlore.dev>
References: <37320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37320#issuecomment-374030347
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37320&attempt_id=c16c651c-5f66-4f6b-a429-5967b747c928)

Attempted: polyml56

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ai5rg50b9vy1rxrzbblixl2x96wl89hy-polyml-5.7.1
shrinking /nix/store/ai5rg50b9vy1rxrzbblixl2x96wl89hy-polyml-5.7.1/bin/polyimport
shrinking /nix/store/ai5rg50b9vy1rxrzbblixl2x96wl89hy-polyml-5.7.1/bin/poly
gzipping man pages under /nix/store/ai5rg50b9vy1rxrzbblixl2x96wl89hy-polyml-5.7.1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ai5rg50b9vy1rxrzbblixl2x96wl89hy-polyml-5.7.1/lib  /nix/store/ai5rg50b9vy1rxrzbblixl2x96wl89hy-polyml-5.7.1/bin
patching script interpreter paths in /nix/store/ai5rg50b9vy1rxrzbblixl2x96wl89hy-polyml-5.7.1
/nix/store/ai5rg50b9vy1rxrzbblixl2x96wl89hy-polyml-5.7.1/bin/polyc: interpreter directive changed from " /bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/ai5rg50b9vy1rxrzbblixl2x96wl89hy-polyml-5.7.1...
/nix/store/ai5rg50b9vy1rxrzbblixl2x96wl89hy-polyml-5.7.1
```
