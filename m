From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.math-classes: 1.0.7 -> 8.8.1
Date: Thu, 29 Nov 2018 11:43:40 +0000
Message-ID: <51222.c442804228@nixpkgs.nixlore.dev>
In-Reply-To: <51222@nixpkgs.nixlore.dev>
References: <51222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51222#issuecomment-442804228
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51222&attempt_id=27c85246-bc70-4df8-8c8f-2fd46c19f15a)

Attempted: coqPackages.math-classes

Partial log (click to expand)
```
make[2]: Entering directory '/build/source'
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6fz4s6rds0sprmka8rh74xc2ifi1f4l6-coq8.8-math-classes-8.8.1
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6fz4s6rds0sprmka8rh74xc2ifi1f4l6-coq8.8-math-classes-8.8.1/lib
patching script interpreter paths in /nix/store/6fz4s6rds0sprmka8rh74xc2ifi1f4l6-coq8.8-math-classes-8.8.1
checking for references to /build in /nix/store/6fz4s6rds0sprmka8rh74xc2ifi1f4l6-coq8.8-math-classes-8.8.1...
cannot link '/nix/store/.links/04snsdfzi3c15ib3afs0823l7x9d0cvnsfhxq0cnxyv30llkiih5' to '/nix/store/6fz4s6rds0sprmka8rh74xc2ifi1f4l6-coq8.8-math-classes-8.8.1/lib/coq/8.8/user-contrib/MathClasses/theory/naturals.glob': No space left on device
```
