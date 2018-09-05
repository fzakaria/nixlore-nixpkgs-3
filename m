From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texinfo: fix for the new perl
Date: Wed, 05 Sep 2018 23:10:28 +0000
Message-ID: <46075.c418910477@nixpkgs.nixlore.dev>
In-Reply-To: <46075@nixpkgs.nixlore.dev>
References: <46075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46075#issuecomment-418910477
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46075&attempt_id=5ff4f624-73d2-4ef9-a70f-040c56a06f87)

Attempted: texinfo, texinfoInteractive

Partial log (click to expand)
```
gzipping man pages under /nix/store/2pxgbkcr847b57b3c9w3z3iff7nby5hr-texinfo-interactive-6.5/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2pxgbkcr847b57b3c9w3z3iff7nby5hr-texinfo-interactive-6.5/lib  /nix/store/2pxgbkcr847b57b3c9w3z3iff7nby5hr-texinfo-interactive-6.5/bin
patching script interpreter paths in /nix/store/2pxgbkcr847b57b3c9w3z3iff7nby5hr-texinfo-interactive-6.5
/nix/store/2pxgbkcr847b57b3c9w3z3iff7nby5hr-texinfo-interactive-6.5/bin/pdftexi2dvi: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/2pxgbkcr847b57b3c9w3z3iff7nby5hr-texinfo-interactive-6.5/bin/texi2dvi: interpreter directive changed from " /bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/2pxgbkcr847b57b3c9w3z3iff7nby5hr-texinfo-interactive-6.5/bin/texi2pdf: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/2pxgbkcr847b57b3c9w3z3iff7nby5hr-texinfo-interactive-6.5/bin/texindex: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/gj1fmxhln1jlwhbi4ivldrp3zpndlmr9-texinfo-6.5
/nix/store/2pxgbkcr847b57b3c9w3z3iff7nby5hr-texinfo-interactive-6.5
```
