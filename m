From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: 332 -> 333
Date: Mon, 07 May 2018 03:09:51 +0000
Message-ID: <40058.c386945646@nixpkgs.nixlore.dev>
In-Reply-To: <40058@nixpkgs.nixlore.dev>
References: <40058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40058#issuecomment-386945646
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40058&attempt_id=c731f998-f950-4c86-a77c-a0749af633e8)

Attempted: xterm

Partial log (click to expand)
```
shrinking /nix/store/w5f067zkhadadsz7a2xh1qg435a8cirw-xterm-333/bin/.resize-wrapped
shrinking /nix/store/w5f067zkhadadsz7a2xh1qg435a8cirw-xterm-333/bin/.xterm-wrapped
gzipping man pages under /nix/store/w5f067zkhadadsz7a2xh1qg435a8cirw-xterm-333/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w5f067zkhadadsz7a2xh1qg435a8cirw-xterm-333/lib  /nix/store/w5f067zkhadadsz7a2xh1qg435a8cirw-xterm-333/bin
patching script interpreter paths in /nix/store/w5f067zkhadadsz7a2xh1qg435a8cirw-xterm-333
/nix/store/w5f067zkhadadsz7a2xh1qg435a8cirw-xterm-333/bin/.uxterm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/w5f067zkhadadsz7a2xh1qg435a8cirw-xterm-333/bin/.koi8rxterm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/w5f067zkhadadsz7a2xh1qg435a8cirw-xterm-333...
/nix/store/w5f067zkhadadsz7a2xh1qg435a8cirw-xterm-333
```
