From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigen3_3: 3.3.4 -> 3.3.5
Date: Tue, 23 Oct 2018 19:30:24 +0000
Message-ID: <48908.c432387133@nixpkgs.nixlore.dev>
In-Reply-To: <48908@nixpkgs.nixlore.dev>
References: <48908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48908#issuecomment-432387133
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48908&attempt_id=90cacf29-62ac-474f-a08b-ea65dfa2e382)

Attempted: halide, libfive, appleseed

Partial log (click to expand)
```
shrinking /nix/store/w61fl7g3ci82wa306z3grh6lq0nl878z-libfive-2018-07-01/lib/libfive.so
shrinking /nix/store/w61fl7g3ci82wa306z3grh6lq0nl878z-libfive-2018-07-01/lib/libfive-guile.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w61fl7g3ci82wa306z3grh6lq0nl878z-libfive-2018-07-01/lib  /nix/store/w61fl7g3ci82wa306z3grh6lq0nl878z-libfive-2018-07-01/bin
patching script interpreter paths in /nix/store/w61fl7g3ci82wa306z3grh6lq0nl878z-libfive-2018-07-01
checking for references to /build in /nix/store/w61fl7g3ci82wa306z3grh6lq0nl878z-libfive-2018-07-01...
postPatchMkspecs
/nix/store/hhfwf70szqldqr8qwspq810is4g2gmxd-halide-2018.02.15
/nix/store/w61fl7g3ci82wa306z3grh6lq0nl878z-libfive-2018-07-01
/nix/store/pd6ra2alz8bs5mmiyxqaihmj8sffl30l-appleseed-1.9.0-beta
```
