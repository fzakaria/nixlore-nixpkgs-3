From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.24.4 -> 0.25.0
Date: Mon, 15 Oct 2018 06:20:45 +0000
Message-ID: <48449.c429721797@nixpkgs.nixlore.dev>
In-Reply-To: <48449@nixpkgs.nixlore.dev>
References: <48449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48449#issuecomment-429721797
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48449&attempt_id=964c0728-9bb0-4379-8560-b0b774919212)

Attempted: ponyc, pony-stable

Partial log (click to expand)
```
---- Passed: serialise/Failures
---- Passed: serialise/BoxedMachineWord
----
---- 302 tests ran.
---- Passed: 302
/nix/store/frkmk9zf3vdkdbh05hlhln8j17srj8fx-bash-4.4-p23/bin/bash: ./stdlib: No such file or directory
make: *** [Makefile:951: test-stdlib] Error 127
builder for '/nix/store/a7y09ryjk38zbv8lq3z0a62hlgp1m1vf-ponyc-0.25.0.drv' failed with exit code 2
cannot build derivation '/nix/store/rbxr3x8mihpvqbv0q00imy2fgs24j394-pony-stable-0.1.6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/a7y09ryjk38zbv8lq3z0a62hlgp1m1vf-ponyc-0.25.0.drv', '/nix/store/rbxr3x8mihpvqbv0q00imy2fgs24j394-pony-stable-0.1.6.drv' failed
```
