From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.mahotas: 1.4.2 -> 1.4.5
Date: Wed, 24 Oct 2018 08:24:15 +0000
Message-ID: <48972.c432560766@nixpkgs.nixlore.dev>
In-Reply-To: <48972@nixpkgs.nixlore.dev>
References: <48972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48972#issuecomment-432560766
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48972&attempt_id=154e2f9b-1b7c-4b2e-bea6-0c7d87f150c0)

Attempted: python36Packages.mahotas

Partial log (click to expand)
```
imread.tests.test_png.test_asym ... ok
imread.tests.test_png.test_random ... ok
imread.tests.test_png.test_non_carray ... ok
imread.tests.test_png.test_binary ... ok
imread.tests.test_png.test_error ... terminate called after throwing an instance of 'CannotReadError'
  what():  Not a PNG file
/nix/store/d9xpfvcvhjkvjcy42667hn4cvwnc2p8q-stdenv-linux/setup: line 1298:  1746 Aborted                 /nix/store/16wqq9ihrkdim3x8xs1lkxa3f4l3p3ir-python3-3.6.6/bin/python3.6m nix_run_setup test
builder for '/nix/store/pck0gnk8p9phdw366kszadpvhc2a5nmm-python3.6-python-imread-0.6.drv' failed with exit code 134
cannot build derivation '/nix/store/scmgc9lwjv40wgsi3hjvhyyzsd9wk0hy-python3.6-mahotas-1.4.5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/scmgc9lwjv40wgsi3hjvhyyzsd9wk0hy-python3.6-mahotas-1.4.5.drv' failed
```
