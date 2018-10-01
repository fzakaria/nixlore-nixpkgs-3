From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: 335 -> 337
Date: Mon, 01 Oct 2018 19:25:57 +0000
Message-ID: <47615.c426032074@nixpkgs.nixlore.dev>
In-Reply-To: <47615@nixpkgs.nixlore.dev>
References: <47615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47615#issuecomment-426032074
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47615&attempt_id=4d6afae0-0eeb-4fdc-b2de-044532c7f1dc)

Attempted: xterm

Partial log (click to expand)
```
Completed installation of executables and documentation.
Use "make install-ti" to install terminfo description.
post-installation fixup
gzipping man pages under /nix/store/3ysvbfzjfj2psb5j33cyi36fz06xg2b6-xterm-337/share/man/
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3ysvbfzjfj2psb5j33cyi36fz06xg2b6-xterm-337/lib  /nix/store/3ysvbfzjfj2psb5j33cyi36fz06xg2b6-xterm-337/bin
patching script interpreter paths in /nix/store/3ysvbfzjfj2psb5j33cyi36fz06xg2b6-xterm-337
/nix/store/3ysvbfzjfj2psb5j33cyi36fz06xg2b6-xterm-337/bin/.uxterm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/3ysvbfzjfj2psb5j33cyi36fz06xg2b6-xterm-337/bin/.koi8rxterm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/3ysvbfzjfj2psb5j33cyi36fz06xg2b6-xterm-337
```
