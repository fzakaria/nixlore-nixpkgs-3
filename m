From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pony-stable: 0.1.1 -> 0.1.2
Date: Wed, 30 May 2018 09:53:49 +0000
Message-ID: <41235.c393102006@nixpkgs.nixlore.dev>
In-Reply-To: <41235@nixpkgs.nixlore.dev>
References: <41235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41235#issuecomment-393102006
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41235&attempt_id=2b73b71e-115c-42d6-987e-3f5c87ef4a01)

Attempted: pony-stable

Partial log (click to expand)
```
mkdir -p /nix/store/8sisv3vb67k1bxnmhdif3vqpmjvqyfka-pony-stable-0.1.2/bin
cp build/release/stable /nix/store/8sisv3vb67k1bxnmhdif3vqpmjvqyfka-pony-stable-0.1.2/bin
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8sisv3vb67k1bxnmhdif3vqpmjvqyfka-pony-stable-0.1.2
shrinking /nix/store/8sisv3vb67k1bxnmhdif3vqpmjvqyfka-pony-stable-0.1.2/bin/stable
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8sisv3vb67k1bxnmhdif3vqpmjvqyfka-pony-stable-0.1.2/bin
patching script interpreter paths in /nix/store/8sisv3vb67k1bxnmhdif3vqpmjvqyfka-pony-stable-0.1.2
checking for references to /build in /nix/store/8sisv3vb67k1bxnmhdif3vqpmjvqyfka-pony-stable-0.1.2...
/nix/store/8sisv3vb67k1bxnmhdif3vqpmjvqyfka-pony-stable-0.1.2
```
