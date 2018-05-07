From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: 332 -> 333
Date: Mon, 07 May 2018 03:09:01 +0000
Message-ID: <40058.c386945513@nixpkgs.nixlore.dev>
In-Reply-To: <40058@nixpkgs.nixlore.dev>
References: <40058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40058#issuecomment-386945513
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40058&attempt_id=5ba790f1-fb80-4f43-80ae-c311517de5b9)

Attempted: xterm

Partial log (click to expand)
```
Completed installation of executables and documentation.
Use "make install-ti" to install terminfo description.
post-installation fixup
gzipping man pages under /nix/store/4ignqbldb5w2mx23yzdxm5mxd4hr4qsf-xterm-333/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4ignqbldb5w2mx23yzdxm5mxd4hr4qsf-xterm-333/lib  /nix/store/4ignqbldb5w2mx23yzdxm5mxd4hr4qsf-xterm-333/bin
patching script interpreter paths in /nix/store/4ignqbldb5w2mx23yzdxm5mxd4hr4qsf-xterm-333
/nix/store/4ignqbldb5w2mx23yzdxm5mxd4hr4qsf-xterm-333/bin/.koi8rxterm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/4ignqbldb5w2mx23yzdxm5mxd4hr4qsf-xterm-333/bin/.uxterm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/4ignqbldb5w2mx23yzdxm5mxd4hr4qsf-xterm-333
```
