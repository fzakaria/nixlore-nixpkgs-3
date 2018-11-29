From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.math-classes: 1.0.7 -> 8.8.1
Date: Thu, 29 Nov 2018 12:15:28 +0000
Message-ID: <51222.c442812577@nixpkgs.nixlore.dev>
In-Reply-To: <51222@nixpkgs.nixlore.dev>
References: <51222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51222#issuecomment-442812577
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51222&attempt_id=fda4110f-df26-4318-b48d-f08353d8b805)

Attempted: coqPackages.math-classes

Partial log (click to expand)
```
INSTALL ./varieties/semirings.glob /nix/store/by3zwgyg7l60fzw7ilz7h06cdmq3yp5b-coq8.8-math-classes-8.8.1/lib/coq/8.8/user-contrib/MathClasses/varieties/
INSTALL ./varieties/setoids.glob /nix/store/by3zwgyg7l60fzw7ilz7h06cdmq3yp5b-coq8.8-math-classes-8.8.1/lib/coq/8.8/user-contrib/MathClasses/varieties/
make[2]: Entering directory '/private/tmp/nix-build-coq8.8-math-classes-8.8.1.drv-0/source'
make[2]: Leaving directory '/private/tmp/nix-build-coq8.8-math-classes-8.8.1.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-coq8.8-math-classes-8.8.1.drv-0/source'
post-installation fixup
strip is /nix/store/mvpvjar6m4jpjcz48715w2pax53djv6g-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/by3zwgyg7l60fzw7ilz7h06cdmq3yp5b-coq8.8-math-classes-8.8.1/lib
patching script interpreter paths in /nix/store/by3zwgyg7l60fzw7ilz7h06cdmq3yp5b-coq8.8-math-classes-8.8.1
/nix/store/by3zwgyg7l60fzw7ilz7h06cdmq3yp5b-coq8.8-math-classes-8.8.1
```
