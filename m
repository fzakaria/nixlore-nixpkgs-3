From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubetail: init at 1.6.1
Date: Wed, 25 Jul 2018 04:33:56 +0000
Message-ID: <44062.c407630318@nixpkgs.nixlore.dev>
In-Reply-To: <44062@nixpkgs.nixlore.dev>
References: <44062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44062#issuecomment-407630318
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44062&attempt_id=5c49f19e-67af-4a02-82ee-d3ee9d3b19a4)

Attempted: kubetail

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xnk4p176djsk9vzc0jhcyb5mgvbnim0l-kubetail-1.6.1
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xnk4p176djsk9vzc0jhcyb5mgvbnim0l-kubetail-1.6.1/bin
patching script interpreter paths in /nix/store/xnk4p176djsk9vzc0jhcyb5mgvbnim0l-kubetail-1.6.1
/nix/store/xnk4p176djsk9vzc0jhcyb5mgvbnim0l-kubetail-1.6.1/bin/kubetail: interpreter directive changed from "/bin/bash" to "/nix/store/n86k15k75jfjqx7k4lzprj055pm7ssjn-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/xnk4p176djsk9vzc0jhcyb5mgvbnim0l-kubetail-1.6.1...
/nix/store/xnk4p176djsk9vzc0jhcyb5mgvbnim0l-kubetail-1.6.1
```
