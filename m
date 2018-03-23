From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snd: 18.1 -> 18.2
Date: Fri, 23 Mar 2018 05:07:22 +0000
Message-ID: <37685.c375546529@nixpkgs.nixlore.dev>
In-Reply-To: <37685@nixpkgs.nixlore.dev>
References: <37685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37685#issuecomment-375546529
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37685&attempt_id=6104c1cc-20ca-4fd3-bd87-0c71825db20f)

Attempted: snd

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n3g291i2cgd7qnf5zz78k4399n6vglhj-snd-18.2
shrinking /nix/store/n3g291i2cgd7qnf5zz78k4399n6vglhj-snd-18.2/bin/snd
gzipping man pages under /nix/store/n3g291i2cgd7qnf5zz78k4399n6vglhj-snd-18.2/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/n3g291i2cgd7qnf5zz78k4399n6vglhj-snd-18.2/bin
patching script interpreter paths in /nix/store/n3g291i2cgd7qnf5zz78k4399n6vglhj-snd-18.2
checking for references to /tmp/nix-build-snd-18.2.drv-0 in /nix/store/n3g291i2cgd7qnf5zz78k4399n6vglhj-snd-18.2...
/nix/store/n3g291i2cgd7qnf5zz78k4399n6vglhj-snd-18.2
```
