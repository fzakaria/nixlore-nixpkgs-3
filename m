From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.composer: 1.6.3 -> 1.6.5
Date: Sun, 24 Jun 2018 20:32:45 +0000
Message-ID: <42369.c399785500@nixpkgs.nixlore.dev>
In-Reply-To: <42369@nixpkgs.nixlore.dev>
References: <42369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42369#issuecomment-399785500
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42369&attempt_id=0934307f-5a34-47eb-8be4-60d1fb5f6fd6)

Attempted: php70Packages.composer, php71Packages.composer, php72Packages.composer, php56Packages.composer

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/gbcz47m9n5d1d30ilaha0qnlmmnjswp4-composer-1.6.5/libexec  /nix/store/gbcz47m9n5d1d30ilaha0qnlmmnjswp4-composer-1.6.5/bin
patching script interpreter paths in /nix/store/gbcz47m9n5d1d30ilaha0qnlmmnjswp4-composer-1.6.5
/nix/store/5vhvr2qz2hviqqrx3mjw9vfg3rjphvax-composer-1.6.5
/nix/store/l2jkhf4bcb01wcrnkdhawka6anw3qjwb-composer-1.6.5
/nix/store/gbcz47m9n5d1d30ilaha0qnlmmnjswp4-composer-1.6.5
/nix/store/22bw93qy63qaawny7178mh9rpkb2gw32-composer-1.6.5
```
