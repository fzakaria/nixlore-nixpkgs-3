From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abduco: refactor (compile on darwin)
Date: Fri, 21 Sep 2018 18:06:36 +0000
Message-ID: <47124.c423624419@nixpkgs.nixlore.dev>
In-Reply-To: <47124@nixpkgs.nixlore.dev>
References: <47124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47124#issuecomment-423624419
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47124&attempt_id=2af81646-6297-435e-b5e7-4886e0a1231e)

Attempted: abduco

Partial log (click to expand)
```
installing manual page to /nix/store/48pn65lhk9s5lqwzni8yz450zkkk1haf-abduco-0.6/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/48pn65lhk9s5lqwzni8yz450zkkk1haf-abduco-0.6
shrinking /nix/store/48pn65lhk9s5lqwzni8yz450zkkk1haf-abduco-0.6/bin/abduco
gzipping man pages under /nix/store/48pn65lhk9s5lqwzni8yz450zkkk1haf-abduco-0.6/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/48pn65lhk9s5lqwzni8yz450zkkk1haf-abduco-0.6/bin
patching script interpreter paths in /nix/store/48pn65lhk9s5lqwzni8yz450zkkk1haf-abduco-0.6
checking for references to /build in /nix/store/48pn65lhk9s5lqwzni8yz450zkkk1haf-abduco-0.6...
/nix/store/48pn65lhk9s5lqwzni8yz450zkkk1haf-abduco-0.6
```
