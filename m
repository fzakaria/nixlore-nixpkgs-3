From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cntlm: add support for darwin
Date: Mon, 23 Jul 2018 12:54:04 +0000
Message-ID: <43993.c407047730@nixpkgs.nixlore.dev>
In-Reply-To: <43993@nixpkgs.nixlore.dev>
References: <43993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43993#issuecomment-407047730
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43993&attempt_id=e870e41b-df7a-43e6-9e62-f0c8293b3f92)

Attempted: cntlm

Partial log (click to expand)
```
7 warnings generated.
Linking cntlm
installing
post-installation fixup
moving /nix/store/sm49n7rsxmhvg7dms0y2c5dhwkzqwg3x-cntlm-0.92.3/man to /nix/store/sm49n7rsxmhvg7dms0y2c5dhwkzqwg3x-cntlm-0.92.3/share/man
gzipping man pages under /nix/store/sm49n7rsxmhvg7dms0y2c5dhwkzqwg3x-cntlm-0.92.3/share/man/
strip is /nix/store/qvj6bdvy7vdaxi3my0nq8ghf14njh8wk-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/sm49n7rsxmhvg7dms0y2c5dhwkzqwg3x-cntlm-0.92.3/bin
patching script interpreter paths in /nix/store/sm49n7rsxmhvg7dms0y2c5dhwkzqwg3x-cntlm-0.92.3
/nix/store/sm49n7rsxmhvg7dms0y2c5dhwkzqwg3x-cntlm-0.92.3
```
