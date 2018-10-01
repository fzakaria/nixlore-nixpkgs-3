From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeself: backport megastep/makeself#142
Date: Mon, 01 Oct 2018 23:26:51 +0000
Message-ID: <45285.c426096846@nixpkgs.nixlore.dev>
In-Reply-To: <45285@nixpkgs.nixlore.dev>
References: <45285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45285#issuecomment-426096846
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45285&attempt_id=8bfeb0db-f9d7-4c7f-a5ed-317c82916fad)

Attempted: makeself

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
gzipping man pages under /nix/store/79dnyl648hv0766fg663bisd1via9gk0-makeself-2.4.0/share/man/
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/79dnyl648hv0766fg663bisd1via9gk0-makeself-2.4.0/bin
patching script interpreter paths in /nix/store/79dnyl648hv0766fg663bisd1via9gk0-makeself-2.4.0
/nix/store/79dnyl648hv0766fg663bisd1via9gk0-makeself-2.4.0/bin/makeself: interpreter directive changed from "/bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/79dnyl648hv0766fg663bisd1via9gk0-makeself-2.4.0
```
