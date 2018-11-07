From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] darwin cf-private fixes
Date: Wed, 07 Nov 2018 23:04:13 +0000
Message-ID: <49880.c436810348@nixpkgs.nixlore.dev>
In-Reply-To: <49880@nixpkgs.nixlore.dev>
References: <49880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49880#issuecomment-436810348
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49880&attempt_id=342e63db-5698-4efc-81f6-961e207e6f81)

Attempted: emacs25, fltk, glfw, keybase, libui, noti, opencv

The following builds were skipped because they don't evaluate on aarch64-linux: alacritty, darwin.trash, emacsMacport

Partial log (click to expand)
```
shrinking /nix/store/jw2sgspf81szigyrkdr81fn5h6vm3ng6-emacs-25.3/bin/.ctags-wrapped
shrinking /nix/store/jw2sgspf81szigyrkdr81fn5h6vm3ng6-emacs-25.3/bin/.emacsclient-wrapped
shrinking /nix/store/jw2sgspf81szigyrkdr81fn5h6vm3ng6-emacs-25.3/bin/.ebrowse-wrapped
shrinking /nix/store/jw2sgspf81szigyrkdr81fn5h6vm3ng6-emacs-25.3/bin/.emacs-25.3-wrapped
gzipping man pages under /nix/store/jw2sgspf81szigyrkdr81fn5h6vm3ng6-emacs-25.3/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jw2sgspf81szigyrkdr81fn5h6vm3ng6-emacs-25.3/libexec  /nix/store/jw2sgspf81szigyrkdr81fn5h6vm3ng6-emacs-25.3/bin
patching script interpreter paths in /nix/store/jw2sgspf81szigyrkdr81fn5h6vm3ng6-emacs-25.3
/nix/store/jw2sgspf81szigyrkdr81fn5h6vm3ng6-emacs-25.3/libexec/emacs/25.3/aarch64-unknown-linux-gnu/.rcs2log-wrapped: interpreter directive changed from " /bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/jw2sgspf81szigyrkdr81fn5h6vm3ng6-emacs-25.3...
```
