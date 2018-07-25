From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubetail: init at 1.6.1
Date: Wed, 25 Jul 2018 04:34:02 +0000
Message-ID: <44062.c407630331@nixpkgs.nixlore.dev>
In-Reply-To: <44062@nixpkgs.nixlore.dev>
References: <44062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44062#issuecomment-407630331
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44062&attempt_id=e287dbc5-321c-4f3b-a1c3-96f42980406d)

Attempted: kubetail

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/sixx1lfy97125f6hxymbwn64cb8z62p3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/f2lnnq068fymppbfvarwdahdvn9a0qdh-kubetail-1.6.1/bin
patching script interpreter paths in /nix/store/f2lnnq068fymppbfvarwdahdvn9a0qdh-kubetail-1.6.1
/nix/store/f2lnnq068fymppbfvarwdahdvn9a0qdh-kubetail-1.6.1/bin/kubetail: interpreter directive changed from "/bin/bash" to "/nix/store/ryb1pmpqm7xiznq5574lifykqrr30hg6-bash-4.4-p23/bin/bash"
/nix/store/f2lnnq068fymppbfvarwdahdvn9a0qdh-kubetail-1.6.1
```
