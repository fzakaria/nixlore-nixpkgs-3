From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Monthly update for Gambit and Gerbil
Date: Wed, 04 Apr 2018 13:20:27 +0000
Message-ID: <38365.c378597088@nixpkgs.nixlore.dev>
In-Reply-To: <38365@nixpkgs.nixlore.dev>
References: <38365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38365#issuecomment-378597088
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38365&attempt_id=29590090-dae5-4d9e-84f6-b2c437a516f6)

Attempted: gambit, gambit-unstable, gerbil-unstable

The following builds were skipped because they don't evaluate on aarch64-linux: garbil

Partial log (click to expand)
```
 ___END_M_COD
 ^~~~~~~~~~~~
_io.c:85192:1: warning: PRE disabled: 17258 basic blocks and 75256 registers; increase --param max-gcse-memory above 162363264 [-Wdisabled-optimization]
_io.c:85192:1: warning: const/copy propagation disabled: 17258 basic blocks and 75256 registers; increase --param max-gcse-memory above 162363264 [-Wdisabled-optimization]
_io.c:85192:1: warning: const/copy propagation disabled: 17060 basic blocks and 75530 registers; increase --param max-gcse-memory above 161182880 [-Wdisabled-optimization]
_io.c:85192:1: warning: const/copy propagation disabled: 17060 basic blocks and 75530 registers; increase --param max-gcse-memory above 161182880 [-Wdisabled-optimization]
building of '/nix/store/mxfmk8qkzxzqw6w7csczghj8r8gmnz2k-gambit-4.8.9.drv' timed out after 3600 seconds
building of '/nix/store/nijfpr7nhc1j92k1c4cr892c603gsln1-gambit-unstable-2018-03-26.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/s8ax14qk9n3s588jy8f2r7caxnyggrlx-gerbil-unstable-2018-04-03.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/mxfmk8qkzxzqw6w7csczghj8r8gmnz2k-gambit-4.8.9.drv', '/nix/store/nijfpr7nhc1j92k1c4cr892c603gsln1-gambit-unstable-2018-03-26.drv', '/nix/store/s8ax14qk9n3s588jy8f2r7caxnyggrlx-gerbil-unstable-2018-04-03.drv' failed
```
