From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pony-stable: 0.1.1 -> 0.1.2
Date: Wed, 30 May 2018 09:51:03 +0000
Message-ID: <41235.c393101208@nixpkgs.nixlore.dev>
In-Reply-To: <41235@nixpkgs.nixlore.dev>
References: <41235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41235#issuecomment-393101208
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41235&attempt_id=9c9dcfb9-4fa1-4e50-aa05-c3441400b5b8)

Attempted: pony-stable

Partial log (click to expand)
```
Writing build/release/stable.o
Linking build/release/stable
installing
mkdir -p /nix/store/2qj2491fdwxjngqp1na26xfzr58swh1p-pony-stable-0.1.2/bin
cp build/release/stable /nix/store/2qj2491fdwxjngqp1na26xfzr58swh1p-pony-stable-0.1.2/bin
post-installation fixup
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2qj2491fdwxjngqp1na26xfzr58swh1p-pony-stable-0.1.2/bin
patching script interpreter paths in /nix/store/2qj2491fdwxjngqp1na26xfzr58swh1p-pony-stable-0.1.2
/nix/store/2qj2491fdwxjngqp1na26xfzr58swh1p-pony-stable-0.1.2
```
