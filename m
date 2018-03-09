From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rename: fix build
Date: Fri, 09 Mar 2018 18:28:13 +0000
Message-ID: <36676.c371903579@nixpkgs.nixlore.dev>
In-Reply-To: <36676@nixpkgs.nixlore.dev>
References: <36676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36676#issuecomment-371903579
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36676&attempt_id=8e7f0bfb-4b8c-4218-9473-0a746854bbe6)

Partial log (click to expand)
```
install flags: pure_install SHELL=/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash
Manifying 1 pod document
Installing /nix/store/jd3ls2d3z0szzyg524v151b438p0q1kn-perl-rename-1.9/share/man/man1/rename.1
Installing /nix/store/jd3ls2d3z0szzyg524v151b438p0q1kn-perl-rename-1.9/bin/rename
post-installation fixup
gzipping man pages under /nix/store/jd3ls2d3z0szzyg524v151b438p0q1kn-perl-rename-1.9/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jd3ls2d3z0szzyg524v151b438p0q1kn-perl-rename-1.9/lib  /nix/store/jd3ls2d3z0szzyg524v151b438p0q1kn-perl-rename-1.9/bin
patching script interpreter paths in /nix/store/jd3ls2d3z0szzyg524v151b438p0q1kn-perl-rename-1.9
/nix/store/jd3ls2d3z0szzyg524v151b438p0q1kn-perl-rename-1.9
```
