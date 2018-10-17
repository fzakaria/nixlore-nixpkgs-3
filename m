From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.category-theory: fix build
Date: Wed, 17 Oct 2018 07:22:33 +0000
Message-ID: <48607.c430518538@nixpkgs.nixlore.dev>
In-Reply-To: <48607@nixpkgs.nixlore.dev>
References: <48607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48607#issuecomment-430518538
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48607&attempt_id=155170ca-796f-49dc-aa9d-d0a259a47589)

Attempted: coqPackages.category-theory

Partial log (click to expand)
```
INSTALL Theory.glob /nix/store/06pwkf4snasp5ic66yw41s8p6ql8j0rp-coq8.8-category-theory-20181016/lib/coq/8.8/user-contrib/Category/
make[1]: Entering directory '/build/category-theory-8049479'
make[1]: Leaving directory '/build/category-theory-8049479'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/06pwkf4snasp5ic66yw41s8p6ql8j0rp-coq8.8-category-theory-20181016
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/06pwkf4snasp5ic66yw41s8p6ql8j0rp-coq8.8-category-theory-20181016/lib
patching script interpreter paths in /nix/store/06pwkf4snasp5ic66yw41s8p6ql8j0rp-coq8.8-category-theory-20181016
checking for references to /build in /nix/store/06pwkf4snasp5ic66yw41s8p6ql8j0rp-coq8.8-category-theory-20181016...
/nix/store/06pwkf4snasp5ic66yw41s8p6ql8j0rp-coq8.8-category-theory-20181016
```
