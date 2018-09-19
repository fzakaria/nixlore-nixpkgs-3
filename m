From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] link-grammar: init at 5.5.0
Date: Wed, 19 Sep 2018 13:35:43 +0000
Message-ID: <46863.c422805947@nixpkgs.nixlore.dev>
In-Reply-To: <46863@nixpkgs.nixlore.dev>
References: <46863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46863#issuecomment-422805947
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46863&attempt_id=be57d73d-a20f-42e8-9ec7-8b3470832ea1)

Attempted: link-grammar

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k8jimcrwvxk5ljsnb429xsbs2a74gxw2-link-grammar-5.5.1-dev/lib
patching script interpreter paths in /nix/store/k8jimcrwvxk5ljsnb429xsbs2a74gxw2-link-grammar-5.5.1-dev
checking for references to /build in /nix/store/k8jimcrwvxk5ljsnb429xsbs2a74gxw2-link-grammar-5.5.1-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/rzbw0z6nhfbq345r3gz2k2zfi179hhjd-link-grammar-5.5.1-man
gzipping man pages under /nix/store/rzbw0z6nhfbq345r3gz2k2zfi179hhjd-link-grammar-5.5.1-man/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/rzbw0z6nhfbq345r3gz2k2zfi179hhjd-link-grammar-5.5.1-man
checking for references to /build in /nix/store/rzbw0z6nhfbq345r3gz2k2zfi179hhjd-link-grammar-5.5.1-man...
/nix/store/w4b1anvln52zrqmvx7wradpg91nqyk38-link-grammar-5.5.1-bin
```
