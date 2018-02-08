From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proofgeneral_HEAD: 2017-11-06 -> 2018-01-30
Date: Thu, 08 Feb 2018 21:30:16 +0000
Message-ID: <34727.c364254519@nixpkgs.nixlore.dev>
In-Reply-To: <34727@nixpkgs.nixlore.dev>
References: <34727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34727#issuecomment-364254519
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34727&attempt_id=7e24e1a9-53b5-40a3-b9ec-75969c23e3ec)

Partial log (click to expand)
```
echo ';;; pg-init.el --- setup for Proof General' > /nix/store/kdnvrl62311rkp9dycg5ndrk87d30n91-ProofGeneral-unstable-2018-01-30/share/emacs/site-lisp/site-start.d/pg-init.el
echo "(setq load-path (append load-path '(\"/nix/store/kdnvrl62311rkp9dycg5ndrk87d30n91-ProofGeneral-unstable-2018-01-30/share/emacs/site-lisp/ProofGeneral/generic\")))" >> /nix/store/kdnvrl62311rkp9dycg5ndrk87d30n91-ProofGeneral-unstable-2018-01-30/share/emacs/site-lisp/site-start.d/pg-init.el
echo "(require 'proof-site)" >> /nix/store/kdnvrl62311rkp9dycg5ndrk87d30n91-ProofGeneral-unstable-2018-01-30/share/emacs/site-lisp/site-start.d/pg-init.el
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kdnvrl62311rkp9dycg5ndrk87d30n91-ProofGeneral-unstable-2018-01-30
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kdnvrl62311rkp9dycg5ndrk87d30n91-ProofGeneral-unstable-2018-01-30/bin
patching script interpreter paths in /nix/store/kdnvrl62311rkp9dycg5ndrk87d30n91-ProofGeneral-unstable-2018-01-30
checking for references to /build in /nix/store/kdnvrl62311rkp9dycg5ndrk87d30n91-ProofGeneral-unstable-2018-01-30...
/nix/store/kdnvrl62311rkp9dycg5ndrk87d30n91-ProofGeneral-unstable-2018-01-30
```
