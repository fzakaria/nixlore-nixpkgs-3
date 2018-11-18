From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.ase: 3.16.2 -> 3.17.0
Date: Sun, 18 Nov 2018 23:48:12 +0000
Message-ID: <50645.c439737284@nixpkgs.nixlore.dev>
In-Reply-To: <50645@nixpkgs.nixlore.dev>
References: <50645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50645#issuecomment-439737284
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50645&attempt_id=7aaa4347-2c6c-4ea3-a6eb-b70a44f91bf0)

Attempted: python36Packages.ase

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/dvhc9bgil2jc64pfc2dlhzvs0qqriz2i-python3.6-ase-3.17.0/lib  /nix/store/dvhc9bgil2jc64pfc2dlhzvs0qqriz2i-python3.6-ase-3.17.0/bin
patching script interpreter paths in /nix/store/dvhc9bgil2jc64pfc2dlhzvs0qqriz2i-python3.6-ase-3.17.0
wrapping `/nix/store/dvhc9bgil2jc64pfc2dlhzvs0qqriz2i-python3.6-ase-3.17.0/bin/ase'...
wrapping `/nix/store/dvhc9bgil2jc64pfc2dlhzvs0qqriz2i-python3.6-ase-3.17.0/bin/ase-build'...
wrapping `/nix/store/dvhc9bgil2jc64pfc2dlhzvs0qqriz2i-python3.6-ase-3.17.0/bin/ase-db'...
wrapping `/nix/store/dvhc9bgil2jc64pfc2dlhzvs0qqriz2i-python3.6-ase-3.17.0/bin/ase-gui'...
wrapping `/nix/store/dvhc9bgil2jc64pfc2dlhzvs0qqriz2i-python3.6-ase-3.17.0/bin/ase-info'...
wrapping `/nix/store/dvhc9bgil2jc64pfc2dlhzvs0qqriz2i-python3.6-ase-3.17.0/bin/ase-run'...
```
