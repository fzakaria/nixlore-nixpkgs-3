From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spass: make gcc dependency explicit
Date: Sat, 17 Mar 2018 12:39:09 +0000
Message-ID: <37165.c373917080@nixpkgs.nixlore.dev>
In-Reply-To: <37165@nixpkgs.nixlore.dev>
References: <37165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37165#issuecomment-373917080
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37165&attempt_id=808ae897-24d4-45df-905d-6b5c703adad0)

Attempted: spass

Partial log (click to expand)
```
shrinking /nix/store/3zf5fva92bj74pgqvarp4gr8p4vnynfn-spass-3.9/bin/dfg2dimacs
shrinking /nix/store/3zf5fva92bj74pgqvarp4gr8p4vnynfn-spass-3.9/bin/dfg2otter
shrinking /nix/store/3zf5fva92bj74pgqvarp4gr8p4vnynfn-spass-3.9/bin/prolog2dfg
shrinking /nix/store/3zf5fva92bj74pgqvarp4gr8p4vnynfn-spass-3.9/bin/FLOTTER
shrinking /nix/store/3zf5fva92bj74pgqvarp4gr8p4vnynfn-spass-3.9/bin/SPASS
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3zf5fva92bj74pgqvarp4gr8p4vnynfn-spass-3.9/bin
patching script interpreter paths in /nix/store/3zf5fva92bj74pgqvarp4gr8p4vnynfn-spass-3.9
checking for references to /build in /nix/store/3zf5fva92bj74pgqvarp4gr8p4vnynfn-spass-3.9...
/nix/store/3zf5fva92bj74pgqvarp4gr8p4vnynfn-spass-3.9
```
