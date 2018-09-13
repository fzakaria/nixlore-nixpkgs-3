From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tamarin-prover: fix ghc 8.4 build
Date: Thu, 13 Sep 2018 12:10:02 +0000
Message-ID: <46597.c420984062@nixpkgs.nixlore.dev>
In-Reply-To: <46597@nixpkgs.nixlore.dev>
References: <46597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46597#issuecomment-420984062
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46597&attempt_id=dc66ffb1-756e-437e-a22a-f331c88b451b)

Attempted: tamarin-prover

Partial log (click to expand)
```
installing
Installing executable tamarin-prover in /nix/store/yzz7fvzz3vdn4sbgyhnadbi8lm88v5v8-tamarin-prover-1.4.0/bin
Warning: The directory
/nix/store/yzz7fvzz3vdn4sbgyhnadbi8lm88v5v8-tamarin-prover-1.4.0/bin is not in
the system search path.
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/yzz7fvzz3vdn4sbgyhnadbi8lm88v5v8-tamarin-prover-1.4.0/lib  /nix/store/yzz7fvzz3vdn4sbgyhnadbi8lm88v5v8-tamarin-prover-1.4.0/bin
patching script interpreter paths in /nix/store/yzz7fvzz3vdn4sbgyhnadbi8lm88v5v8-tamarin-prover-1.4.0
/nix/store/yzz7fvzz3vdn4sbgyhnadbi8lm88v5v8-tamarin-prover-1.4.0
```
