From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icoutils: 0.31.3 -> 0.32.2
Date: Fri, 09 Mar 2018 03:14:53 +0000
Message-ID: <36597.c371700645@nixpkgs.nixlore.dev>
In-Reply-To: <36597@nixpkgs.nixlore.dev>
References: <36597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36597#issuecomment-371700645
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36597&attempt_id=acf908a9-668b-4795-a623-c2a2e77a42c3)

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-icoutils-0.32.2.drv-0/icoutils-0.32.2'
make[1]: Leaving directory '/private/tmp/nix-build-icoutils-0.32.2.drv-0/icoutils-0.32.2'
post-installation fixup
gzipping man pages under /nix/store/q4fs6m0gv6l07sclz2w21mqr376n91ma-icoutils-0.32.2/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/q4fs6m0gv6l07sclz2w21mqr376n91ma-icoutils-0.32.2/bin
patching script interpreter paths in /nix/store/q4fs6m0gv6l07sclz2w21mqr376n91ma-icoutils-0.32.2
/nix/store/q4fs6m0gv6l07sclz2w21mqr376n91ma-icoutils-0.32.2/bin/.extresso-wrapped: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/zdy8xlih8znc7kkgdwhsih504hy8c8w0-perl-5.24.3/bin/perl -w"
/nix/store/q4fs6m0gv6l07sclz2w21mqr376n91ma-icoutils-0.32.2/bin/.genresscript-wrapped: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/zdy8xlih8znc7kkgdwhsih504hy8c8w0-perl-5.24.3/bin/perl -w"
```
