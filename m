From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmd: 6.3.0 -> 6.4.0
Date: Wed, 06 Jun 2018 05:30:16 +0000
Message-ID: <41529.c394944864@nixpkgs.nixlore.dev>
In-Reply-To: <41529@nixpkgs.nixlore.dev>
References: <41529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41529#issuecomment-394944864
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41529&attempt_id=e157dda6-ba9f-4f1b-9421-027d7b6edb09)

Attempted: pmd

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qd1dw930w5y4az3gvmla37rwka6w93w3-pmd-6.4.0/lib  /nix/store/qd1dw930w5y4az3gvmla37rwka6w93w3-pmd-6.4.0/bin
patching script interpreter paths in /nix/store/qd1dw930w5y4az3gvmla37rwka6w93w3-pmd-6.4.0
/nix/store/qd1dw930w5y4az3gvmla37rwka6w93w3-pmd-6.4.0/bin/run.sh: interpreter directive changed from "/bin/bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/qd1dw930w5y4az3gvmla37rwka6w93w3-pmd-6.4.0
```
