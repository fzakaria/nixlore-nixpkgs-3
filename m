From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.batteries: 2.8.0 -> 2.9.0
Date: Thu, 13 Sep 2018 05:49:12 +0000
Message-ID: <46532.c420891322@nixpkgs.nixlore.dev>
In-Reply-To: <46532@nixpkgs.nixlore.dev>
References: <46532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46532#issuecomment-420891322
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46532&attempt_id=19745d2c-24d8-485b-a447-02cc44260401)

Attempted: fstar, satysfi

Partial log (click to expand)
```
cd ../../ucontrib && find . -type f -exec install -m 644 -D {} /nix/store/fqk7h1a5l1sh4y4ryxc4122g57af42cl-fstar-0.9.6.0/share/fstar/contrib/{} \;
# Then the tutorial
cd ../../doc/tutorial && find . -type f -exec install -m 644 -D {} /nix/store/fqk7h1a5l1sh4y4ryxc4122g57af42cl-fstar-0.9.6.0/share/fstar/tutorial/{} \;
make: Leaving directory '/private/tmp/nix-build-fstar-0.9.6.0.drv-0/source/src/ocaml-output'
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/fqk7h1a5l1sh4y4ryxc4122g57af42cl-fstar-0.9.6.0/lib  /nix/store/fqk7h1a5l1sh4y4ryxc4122g57af42cl-fstar-0.9.6.0/bin
patching script interpreter paths in /nix/store/fqk7h1a5l1sh4y4ryxc4122g57af42cl-fstar-0.9.6.0
/nix/store/fqk7h1a5l1sh4y4ryxc4122g57af42cl-fstar-0.9.6.0
/nix/store/15877n3d0v7bqzw17j8d4p1sfspd1bq2-satysfi-2018-03-07
```
