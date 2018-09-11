From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_import: 1.4 -> 1.5
Date: Tue, 11 Sep 2018 05:35:24 +0000
Message-ID: <46489.c420152418@nixpkgs.nixlore.dev>
In-Reply-To: <46489@nixpkgs.nixlore.dev>
References: <46489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46489#issuecomment-420152418
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46489&attempt_id=a07797fb-8ceb-449b-b4a6-47f2ce387fc5)

Attempted: fstar

The following builds were skipped because they don't evaluate on x86_64-darwin: pyre

Partial log (click to expand)
```
cd ../../examples && find . -type f -exec install -m 644 -D {} /nix/store/b2c1jcp7asvpprixdpc29fi09kiifsym-fstar-0.9.6.0/share/fstar/examples/{} \;
cd ../../ucontrib && find . -type f -exec install -m 644 -D {} /nix/store/b2c1jcp7asvpprixdpc29fi09kiifsym-fstar-0.9.6.0/share/fstar/contrib/{} \;
# Then the tutorial
cd ../../doc/tutorial && find . -type f -exec install -m 644 -D {} /nix/store/b2c1jcp7asvpprixdpc29fi09kiifsym-fstar-0.9.6.0/share/fstar/tutorial/{} \;
make: Leaving directory '/private/tmp/nix-build-fstar-0.9.6.0.drv-0/source/src/ocaml-output'
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/b2c1jcp7asvpprixdpc29fi09kiifsym-fstar-0.9.6.0/lib  /nix/store/b2c1jcp7asvpprixdpc29fi09kiifsym-fstar-0.9.6.0/bin
patching script interpreter paths in /nix/store/b2c1jcp7asvpprixdpc29fi09kiifsym-fstar-0.9.6.0
/nix/store/b2c1jcp7asvpprixdpc29fi09kiifsym-fstar-0.9.6.0
```
