From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update gambit and gerbil to new upstream releases
Date: Tue, 20 Nov 2018 01:13:44 +0000
Message-ID: <50741.c440100261@nixpkgs.nixlore.dev>
In-Reply-To: <50741@nixpkgs.nixlore.dev>
References: <50741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50741#issuecomment-440100261
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50741&attempt_id=65af465a-3d43-4f60-9474-00727c45b73a)

Attempted: gambit, gerbil, gambit-unstable, gerbil-unstable

Partial log (click to expand)
```
shrinking /nix/store/vfc6x4cjh1niyjbbhnaraanarrl80156-gerbil-0.14/lib/gerbil/compiler/ssxi__1.o1
shrinking /nix/store/vfc6x4cjh1niyjbbhnaraanarrl80156-gerbil-0.14/lib/gerbil/compiler/optimize-top__rt.o1
shrinking /nix/store/vfc6x4cjh1niyjbbhnaraanarrl80156-gerbil-0.14/lib/gerbil/compiler/optimize-ann__0.o1
shrinking /nix/store/vfc6x4cjh1niyjbbhnaraanarrl80156-gerbil-0.14/lib/gerbil/compiler/optimize-ann__rt.o1
shrinking /nix/store/vfc6x4cjh1niyjbbhnaraanarrl80156-gerbil-0.14/lib/gerbil/compiler/driver__rt.o1
shrinking /nix/store/vfc6x4cjh1niyjbbhnaraanarrl80156-gerbil-0.14/lib/gerbil/core$_expander-runtime___rt.o1
shrinking /nix/store/vfc6x4cjh1niyjbbhnaraanarrl80156-gerbil-0.14/lib/gerbil/core$_sugar_$_sugar_1___rt.o1
patching script interpreter paths in /nix/store/vfc6x4cjh1niyjbbhnaraanarrl80156-gerbil-0.14
checking for references to /build in /nix/store/vfc6x4cjh1niyjbbhnaraanarrl80156-gerbil-0.14...
cannot link '/nix/store/.links/1qvw97zv42c9d3361alg8fnnyc8fwg5k7hrcygai5mpkk1k0g0l1' to '/nix/store/vfc6x4cjh1niyjbbhnaraanarrl80156-gerbil-0.14/lib/gerbil/compiler/ssxi__rt.o1': No space left on device
```
