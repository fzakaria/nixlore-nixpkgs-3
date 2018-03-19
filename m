From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.6.8 -> 1.7.0
Date: Mon, 19 Mar 2018 02:27:37 +0000
Message-ID: <37340.c374083363@nixpkgs.nixlore.dev>
In-Reply-To: <37340@nixpkgs.nixlore.dev>
References: <37340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37340#issuecomment-374083363
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37340&attempt_id=5cad051b-ec4f-488f-968e-9961fcdab0af)

Attempted: unbound

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/ck9x5c7gvli05dmv9iagvhbmclylm60z-unbound-1.7.0/lib  /nix/store/ck9x5c7gvli05dmv9iagvhbmclylm60z-unbound-1.7.0/bin
patching script interpreter paths in /nix/store/ck9x5c7gvli05dmv9iagvhbmclylm60z-unbound-1.7.0
/nix/store/ck9x5c7gvli05dmv9iagvhbmclylm60z-unbound-1.7.0/bin/unbound-control-setup: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8lzwlqr066zap0k2sr9afvwqahxiijzr-unbound-1.7.0-lib/lib
patching script interpreter paths in /nix/store/8lzwlqr066zap0k2sr9afvwqahxiijzr-unbound-1.7.0-lib
gzipping man pages under /nix/store/w7x16m4w7y6hnvni9cczg0h32isx5c1p-unbound-1.7.0-man/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/w7x16m4w7y6hnvni9cczg0h32isx5c1p-unbound-1.7.0-man
/nix/store/ck9x5c7gvli05dmv9iagvhbmclylm60z-unbound-1.7.0
```
