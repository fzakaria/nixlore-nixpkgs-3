From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.POE: init at 1.367
Date: Thu, 08 Mar 2018 21:42:30 +0000
Message-ID: <36117.c371634230@nixpkgs.nixlore.dev>
In-Reply-To: <36117@nixpkgs.nixlore.dev>
References: <36117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36117#issuecomment-371634230
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36117&attempt_id=83cc4c2b-35c6-44d8-8222-cd04c62a655b)

Partial log (click to expand)
```
post-installation fixup
Moving /nix/store/6lbkcfjdrnniblaz9rivx6z41z5zacig-perl-POE-1.367/share/man/man3 to /nix/store/f9ml1s9bi9l93wgd13y3d3bzarhcghq1-perl-POE-1.367-devdoc/share/man/man3
Removing empty /nix/store/6lbkcfjdrnniblaz9rivx6z41z5zacig-perl-POE-1.367/share/man/ and (possibly) its parents
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6lbkcfjdrnniblaz9rivx6z41z5zacig-perl-POE-1.367/lib
patching script interpreter paths in /nix/store/6lbkcfjdrnniblaz9rivx6z41z5zacig-perl-POE-1.367
gzipping man pages under /nix/store/f9ml1s9bi9l93wgd13y3d3bzarhcghq1-perl-POE-1.367-devdoc/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/f9ml1s9bi9l93wgd13y3d3bzarhcghq1-perl-POE-1.367-devdoc
/nix/store/6lbkcfjdrnniblaz9rivx6z41z5zacig-perl-POE-1.367
```
