From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idrisPackages.{categories,derive}: Use upstream instead of forks
Date: Fri, 26 Oct 2018 11:18:46 +0000
Message-ID: <49143.c433375103@nixpkgs.nixlore.dev>
In-Reply-To: <49143@nixpkgs.nixlore.dev>
References: <49143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49143#issuecomment-433375103
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49143&attempt_id=d0919603-a2e3-403d-987b-9866fcb684ee)

Attempted: idrisPackages.derive, idrisPackages.categories

Partial log (click to expand)
```
Leaving directory `./src'
Attempting to install IdrisDocs for derive in: /nix/store/z61yz2q98m4n6lrzmj27jsjam2hazkzy-idris-derive-2018-07-02/doc/derive
Warning: Ignoring empty or non-existing namespace 'Derive.Kit'
Warning: Ignoring empty or non-existing namespace 'Derive.ShowTests'
post-installation fixup
moving /nix/store/z61yz2q98m4n6lrzmj27jsjam2hazkzy-idris-derive-2018-07-02/doc to /nix/store/z61yz2q98m4n6lrzmj27jsjam2hazkzy-idris-derive-2018-07-02/share/doc
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/z61yz2q98m4n6lrzmj27jsjam2hazkzy-idris-derive-2018-07-02
/nix/store/z61yz2q98m4n6lrzmj27jsjam2hazkzy-idris-derive-2018-07-02
/nix/store/h4dclkx2z978nrr2flqn8nsg1axbq1ds-idris-categories-2018-07-02
```
