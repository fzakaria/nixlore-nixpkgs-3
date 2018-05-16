From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-ipython: 5.6.0 -> 5.7.0
Date: Wed, 16 May 2018 08:51:47 +0000
Message-ID: <40576.c389445080@nixpkgs.nixlore.dev>
In-Reply-To: <40576@nixpkgs.nixlore.dev>
References: <40576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40576#issuecomment-389445080
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40576&attempt_id=6cc8699b-c39f-4437-be69-3a4d8f4ff020)

Attempted: python2.pkgs.ipython_5

Partial log (click to expand)
```
gzipping man pages under /nix/store/mlb1zdqkp3bcv6npsqj106bsmjaw442g-python2.7-ipython-5.7.0/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mlb1zdqkp3bcv6npsqj106bsmjaw442g-python2.7-ipython-5.7.0/lib  /nix/store/mlb1zdqkp3bcv6npsqj106bsmjaw442g-python2.7-ipython-5.7.0/bin
patching script interpreter paths in /nix/store/mlb1zdqkp3bcv6npsqj106bsmjaw442g-python2.7-ipython-5.7.0
checking for references to /build in /nix/store/mlb1zdqkp3bcv6npsqj106bsmjaw442g-python2.7-ipython-5.7.0...
wrapping `/nix/store/mlb1zdqkp3bcv6npsqj106bsmjaw442g-python2.7-ipython-5.7.0/bin/ipython2'...
wrapping `/nix/store/mlb1zdqkp3bcv6npsqj106bsmjaw442g-python2.7-ipython-5.7.0/bin/iptest'...
wrapping `/nix/store/mlb1zdqkp3bcv6npsqj106bsmjaw442g-python2.7-ipython-5.7.0/bin/iptest2'...
wrapping `/nix/store/mlb1zdqkp3bcv6npsqj106bsmjaw442g-python2.7-ipython-5.7.0/bin/ipython'...
/nix/store/mlb1zdqkp3bcv6npsqj106bsmjaw442g-python2.7-ipython-5.7.0
```
