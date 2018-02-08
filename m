From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proofgeneral_HEAD: 2017-11-06 -> 2018-01-30
Date: Thu, 08 Feb 2018 21:29:06 +0000
Message-ID: <34727.c364254207@nixpkgs.nixlore.dev>
In-Reply-To: <34727@nixpkgs.nixlore.dev>
References: <34727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34727#issuecomment-364254207
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34727&attempt_id=c2718211-d8ed-441f-a9ca-4e8b87d25ec5)

Partial log (click to expand)
```
echo ';;; pg-init.el --- setup for Proof General' > /nix/store/szfs22ywh1283vs4pbzh74w3zzvbc7yd-ProofGeneral-unstable-2018-01-30/share/emacs/site-lisp/site-start.d/pg-init.el
echo "(setq load-path (append load-path '(\"/nix/store/szfs22ywh1283vs4pbzh74w3zzvbc7yd-ProofGeneral-unstable-2018-01-30/share/emacs/site-lisp/ProofGeneral/generic\")))" >> /nix/store/szfs22ywh1283vs4pbzh74w3zzvbc7yd-ProofGeneral-unstable-2018-01-30/share/emacs/site-lisp/site-start.d/pg-init.el
echo "(require 'proof-site)" >> /nix/store/szfs22ywh1283vs4pbzh74w3zzvbc7yd-ProofGeneral-unstable-2018-01-30/share/emacs/site-lisp/site-start.d/pg-init.el
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/szfs22ywh1283vs4pbzh74w3zzvbc7yd-ProofGeneral-unstable-2018-01-30
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/szfs22ywh1283vs4pbzh74w3zzvbc7yd-ProofGeneral-unstable-2018-01-30/bin 
patching script interpreter paths in /nix/store/szfs22ywh1283vs4pbzh74w3zzvbc7yd-ProofGeneral-unstable-2018-01-30
checking for references to /tmp/nix-build-ProofGeneral-unstable-2018-01-30.drv-0 in /nix/store/szfs22ywh1283vs4pbzh74w3zzvbc7yd-ProofGeneral-unstable-2018-01-30...
/nix/store/szfs22ywh1283vs4pbzh74w3zzvbc7yd-ProofGeneral-unstable-2018-01-30
```
