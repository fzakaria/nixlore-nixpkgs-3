From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.6.8 -> 1.7.0
Date: Mon, 19 Mar 2018 05:16:49 +0000
Message-ID: <37340.c374103665@nixpkgs.nixlore.dev>
In-Reply-To: <37340@nixpkgs.nixlore.dev>
References: <37340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37340#issuecomment-374103665
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37340&attempt_id=584cf344-3896-4d2b-9082-f8f5cdf778b0)

Attempted: unbound

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/xsdz3dpc2jyz5795wb8c85g810vvzkw4-unbound-1.7.0/lib  /nix/store/xsdz3dpc2jyz5795wb8c85g810vvzkw4-unbound-1.7.0/bin
patching script interpreter paths in /nix/store/xsdz3dpc2jyz5795wb8c85g810vvzkw4-unbound-1.7.0
/nix/store/xsdz3dpc2jyz5795wb8c85g810vvzkw4-unbound-1.7.0/bin/unbound-control-setup: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mwcfqgwba1g9nfa70qa3sbyycrvlz5l0-unbound-1.7.0-lib/lib
patching script interpreter paths in /nix/store/mwcfqgwba1g9nfa70qa3sbyycrvlz5l0-unbound-1.7.0-lib
gzipping man pages under /nix/store/dj3qngyw4jcd1dfz8lrklx22j9vf10r3-unbound-1.7.0-man/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/dj3qngyw4jcd1dfz8lrklx22j9vf10r3-unbound-1.7.0-man
/nix/store/xsdz3dpc2jyz5795wb8c85g810vvzkw4-unbound-1.7.0
```
