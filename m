From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etherape: 0.9.13 -> 0.9.17
Date: Thu, 31 May 2018 21:33:21 +0000
Message-ID: <41332.c393687670@nixpkgs.nixlore.dev>
In-Reply-To: <41332@nixpkgs.nixlore.dev>
References: <41332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41332#issuecomment-393687670
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41332&attempt_id=f07b9fcf-1a09-4b56-b44c-cf6f28890763)

Attempted: etherape

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6k905dna6yphgxmqiqb0nzfdsc2jg9ds-etherape-0.9.17
shrinking /nix/store/6k905dna6yphgxmqiqb0nzfdsc2jg9ds-etherape-0.9.17/bin/etherape
gzipping man pages under /nix/store/6k905dna6yphgxmqiqb0nzfdsc2jg9ds-etherape-0.9.17/share/man/
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6k905dna6yphgxmqiqb0nzfdsc2jg9ds-etherape-0.9.17/bin
patching script interpreter paths in /nix/store/6k905dna6yphgxmqiqb0nzfdsc2jg9ds-etherape-0.9.17
checking for references to /build in /nix/store/6k905dna6yphgxmqiqb0nzfdsc2jg9ds-etherape-0.9.17...
/nix/store/6k905dna6yphgxmqiqb0nzfdsc2jg9ds-etherape-0.9.17
```
