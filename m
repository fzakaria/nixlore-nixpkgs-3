From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-serve: patch for nix 2.0
Date: Tue, 20 Mar 2018 16:33:29 +0000
Message-ID: <37459.c374665790@nixpkgs.nixlore.dev>
In-Reply-To: <37459@nixpkgs.nixlore.dev>
References: <37459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37459#issuecomment-374665790
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37459&attempt_id=ab731234-b9de-474f-b1f0-d9a722113c67)

Attempted: nix-serve

Partial log (click to expand)
```
source root is source
patching sources
configuring
no configure script, doing nothing
installing
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rx70kp3vf5bgc78llsl05l0wmhlddmk9-nix-serve-0.2-e4675e3/libexec  /nix/store/rx70kp3vf5bgc78llsl05l0wmhlddmk9-nix-serve-0.2-e4675e3/bin
patching script interpreter paths in /nix/store/rx70kp3vf5bgc78llsl05l0wmhlddmk9-nix-serve-0.2-e4675e3
/nix/store/rx70kp3vf5bgc78llsl05l0wmhlddmk9-nix-serve-0.2-e4675e3
```
