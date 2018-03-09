From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 1.4.4 -> 1.4.5
Date: Fri, 09 Mar 2018 19:19:40 +0000
Message-ID: <36682.c371918428@nixpkgs.nixlore.dev>
In-Reply-To: <36682@nixpkgs.nixlore.dev>
References: <36682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36682#issuecomment-371918428
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36682&attempt_id=b245d9e1-cdcf-47fd-9fba-1e1d029d64f7)

Partial log (click to expand)
```
 core and contribs in /nix/store/z50gck1il54mzhbsayxgs6iy593fgiqx-sbcl-1.4.5/lib/sbcl/

Documentation:
 man /nix/store/z50gck1il54mzhbsayxgs6iy593fgiqx-sbcl-1.4.5/share/man/man1/sbcl.1
post-installation fixup
gzipping man pages under /nix/store/z50gck1il54mzhbsayxgs6iy593fgiqx-sbcl-1.4.5/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/z50gck1il54mzhbsayxgs6iy593fgiqx-sbcl-1.4.5/lib  /nix/store/z50gck1il54mzhbsayxgs6iy593fgiqx-sbcl-1.4.5/bin
patching script interpreter paths in /nix/store/z50gck1il54mzhbsayxgs6iy593fgiqx-sbcl-1.4.5
/nix/store/z50gck1il54mzhbsayxgs6iy593fgiqx-sbcl-1.4.5
```
