From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpegoptim: 1.4.4 -> 1.4.5
Date: Mon, 02 Apr 2018 19:58:42 +0000
Message-ID: <38349.c378026707@nixpkgs.nixlore.dev>
In-Reply-To: <38349@nixpkgs.nixlore.dev>
References: <38349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38349#issuecomment-378026707
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38349&attempt_id=e5eb90db-61f9-4084-8b13-5bcc2d214b3d)

Attempted: jpegoptim

Partial log (click to expand)
```
/nix/store/ix13lzspi4vdn4wyn91l8vjl2dsfn0wa-coreutils-8.29/bin/install -c -d -m 755 /nix/store/jyqlnjjkwv06cmz4104yb59i16chkiqp-jpegoptim-1.4.5/share/man/man1
/nix/store/ix13lzspi4vdn4wyn91l8vjl2dsfn0wa-coreutils-8.29/bin/install -c -d -m 755 /nix/store/jyqlnjjkwv06cmz4104yb59i16chkiqp-jpegoptim-1.4.5/bin
/nix/store/ix13lzspi4vdn4wyn91l8vjl2dsfn0wa-coreutils-8.29/bin/install -c -m 644 jpegoptim.1 /nix/store/jyqlnjjkwv06cmz4104yb59i16chkiqp-jpegoptim-1.4.5/share/man/man1/jpegoptim.1
/nix/store/ix13lzspi4vdn4wyn91l8vjl2dsfn0wa-coreutils-8.29/bin/install -c -m 755 jpegoptim /nix/store/jyqlnjjkwv06cmz4104yb59i16chkiqp-jpegoptim-1.4.5/bin/jpegoptim
post-installation fixup
gzipping man pages under /nix/store/jyqlnjjkwv06cmz4104yb59i16chkiqp-jpegoptim-1.4.5/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jyqlnjjkwv06cmz4104yb59i16chkiqp-jpegoptim-1.4.5/bin
patching script interpreter paths in /nix/store/jyqlnjjkwv06cmz4104yb59i16chkiqp-jpegoptim-1.4.5
/nix/store/jyqlnjjkwv06cmz4104yb59i16chkiqp-jpegoptim-1.4.5
```
