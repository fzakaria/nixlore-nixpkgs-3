From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpoly: 0.1.5 -> 0.1.7 (noop), cleanup a bit to modern style
Date: Thu, 12 Jul 2018 22:55:45 +0000
Message-ID: <43441.c404675970@nixpkgs.nixlore.dev>
In-Reply-To: <43441@nixpkgs.nixlore.dev>
References: <43441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43441#issuecomment-404675970
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43441&attempt_id=a6a4e35f-15e3-40ed-8146-a0584ac46f4e)

Attempted: yices

Partial log (click to expand)
```
shrinking /nix/store/rl1d219j4fhh21whxgl7cc9k3yvi62hs-yices-2.6.0/lib/libyices.so.2.6.0
shrinking /nix/store/rl1d219j4fhh21whxgl7cc9k3yvi62hs-yices-2.6.0/bin/yices-smt2
shrinking /nix/store/rl1d219j4fhh21whxgl7cc9k3yvi62hs-yices-2.6.0/bin/yices-smt
shrinking /nix/store/rl1d219j4fhh21whxgl7cc9k3yvi62hs-yices-2.6.0/bin/yices-sat
shrinking /nix/store/rl1d219j4fhh21whxgl7cc9k3yvi62hs-yices-2.6.0/bin/yices
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rl1d219j4fhh21whxgl7cc9k3yvi62hs-yices-2.6.0/lib  /nix/store/rl1d219j4fhh21whxgl7cc9k3yvi62hs-yices-2.6.0/bin
patching script interpreter paths in /nix/store/rl1d219j4fhh21whxgl7cc9k3yvi62hs-yices-2.6.0
checking for references to /build in /nix/store/rl1d219j4fhh21whxgl7cc9k3yvi62hs-yices-2.6.0...
/nix/store/rl1d219j4fhh21whxgl7cc9k3yvi62hs-yices-2.6.0
```
