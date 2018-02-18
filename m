From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 1.4.3 -> 1.4.4, tested on nixos
Date: Sun, 18 Feb 2018 11:44:01 +0000
Message-ID: <35098.c366510104@nixpkgs.nixlore.dev>
In-Reply-To: <35098@nixpkgs.nixlore.dev>
References: <35098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35098#issuecomment-366510104
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35098&attempt_id=57550dc3-c74e-43c2-86a6-02c69d2c2630)

Partial log (click to expand)
```
writing 2068480 bytes from the immobile space at 0x20300000
writing 11961712 bytes from the immobile space at 0x21b00000
done]
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qpfscwic27lwkx3mmi55fzrzv4jaj69y-quicklisp-to-nix-1.0.0
shrinking /nix/store/qpfscwic27lwkx3mmi55fzrzv4jaj69y-quicklisp-to-nix-1.0.0/bin/quicklisp-to-nix
patching script interpreter paths in /nix/store/qpfscwic27lwkx3mmi55fzrzv4jaj69y-quicklisp-to-nix-1.0.0
checking for references to /tmp/nix-build-quicklisp-to-nix-1.0.0.drv-0 in /nix/store/qpfscwic27lwkx3mmi55fzrzv4jaj69y-quicklisp-to-nix-1.0.0...
error: build of ‘/nix/store/ass93h7wkdy7780lhkvlinvdzp9c4bqr-lisp-pgloader-v3.4.1.drv’, ‘/nix/store/m7m958pzn18jf53xlsz54hx9c277hbyf-lisp-postmodern-20180131-git.drv’ failed
```
