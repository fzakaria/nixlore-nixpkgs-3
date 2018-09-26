From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paxctl: Fix darwin and cross without mass-rebuild
Date: Wed, 26 Sep 2018 19:00:30 +0000
Message-ID: <47400.c424832268@nixpkgs.nixlore.dev>
In-Reply-To: <47400@nixpkgs.nixlore.dev>
References: <47400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47400#issuecomment-424832268
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47400&attempt_id=2b602e3c-63a7-4e6e-9f58-76668b14ece3)

Attempted: paxctl

Partial log (click to expand)
```
install flags: SHELL=/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/bash DESTDIR=\$\(out\) MANDIR=share/man/man1 install
install -D  --mode a=rx paxctl /nix/store/80mi7mc9dvgf3ba3f95fqnmmrfyzf4p2-paxctl-0.9/sbin/paxctl
install -D  --mode a=r paxctl.1 /nix/store/80mi7mc9dvgf3ba3f95fqnmmrfyzf4p2-paxctl-0.9/share/man/man1/paxctl.1
post-installation fixup
gzipping man pages under /nix/store/80mi7mc9dvgf3ba3f95fqnmmrfyzf4p2-paxctl-0.9/share/man/
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/80mi7mc9dvgf3ba3f95fqnmmrfyzf4p2-paxctl-0.9/sbin
patching script interpreter paths in /nix/store/80mi7mc9dvgf3ba3f95fqnmmrfyzf4p2-paxctl-0.9
moving /nix/store/80mi7mc9dvgf3ba3f95fqnmmrfyzf4p2-paxctl-0.9/sbin/* to /nix/store/80mi7mc9dvgf3ba3f95fqnmmrfyzf4p2-paxctl-0.9/bin
/nix/store/80mi7mc9dvgf3ba3f95fqnmmrfyzf4p2-paxctl-0.9
```
