From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tig: 2.3.2 -> 2.3.3
Date: Sun, 25 Feb 2018 11:35:32 +0000
Message-ID: <35535.c368302157@nixpkgs.nixlore.dev>
In-Reply-To: <35535@nixpkgs.nixlore.dev>
References: <35535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35535#issuecomment-368302157
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35535&attempt_id=7648b157-8729-46c3-ba48-c46b79e30b05)

Partial log (click to expand)
```
   INSTALL  README.html -> /nix/store/jfa9a7pyy46bqvkk23h96c42cxhhgilk-tig-2.3.3/share/doc//tig
   INSTALL  INSTALL.html -> /nix/store/jfa9a7pyy46bqvkk23h96c42cxhhgilk-tig-2.3.3/share/doc//tig
   INSTALL  NEWS.html -> /nix/store/jfa9a7pyy46bqvkk23h96c42cxhhgilk-tig-2.3.3/share/doc//tig
rm doc/tigmanual.7.xml doc/tig.1.xml doc/tigrc.5.xml
post-installation fixup
gzipping man pages under /nix/store/jfa9a7pyy46bqvkk23h96c42cxhhgilk-tig-2.3.3/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jfa9a7pyy46bqvkk23h96c42cxhhgilk-tig-2.3.3/bin
patching script interpreter paths in /nix/store/jfa9a7pyy46bqvkk23h96c42cxhhgilk-tig-2.3.3
/nix/store/jfa9a7pyy46bqvkk23h96c42cxhhgilk-tig-2.3.3
```
