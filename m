From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_emacs:_25.3_=E2=86=92_26.1?=
Date: Mon, 28 May 2018 15:55:26 +0000
Message-ID: <41181.c392560477@nixpkgs.nixlore.dev>
In-Reply-To: <41181@nixpkgs.nixlore.dev>
References: <41181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41181#issuecomment-392560477
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41181&attempt_id=70a4afb7-4323-429e-8f78-d56bd19d29ed)

Attempted: emacs

Partial log (click to expand)
```
    reference to free variable `tramp-remote-path'
/nix/store/p8ylblab1cdybfl9z8kddncp5zdgiaml-emacs-26.1/share/emacs/site-lisp/site-start.el:37:18:Warning:
    assignment to free variable `tramp-remote-path'
post-installation fixup
gzipping man pages under /nix/store/p8ylblab1cdybfl9z8kddncp5zdgiaml-emacs-26.1/share/man/
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/p8ylblab1cdybfl9z8kddncp5zdgiaml-emacs-26.1/lib  /nix/store/p8ylblab1cdybfl9z8kddncp5zdgiaml-emacs-26.1/libexec  /nix/store/p8ylblab1cdybfl9z8kddncp5zdgiaml-emacs-26.1/bin
patching script interpreter paths in /nix/store/p8ylblab1cdybfl9z8kddncp5zdgiaml-emacs-26.1
/nix/store/p8ylblab1cdybfl9z8kddncp5zdgiaml-emacs-26.1/libexec/emacs/26.1/x86_64-apple-darwin16.3.0/rcs2log: interpreter directive changed from " /bin/sh" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/sh"
/nix/store/p8ylblab1cdybfl9z8kddncp5zdgiaml-emacs-26.1
```
