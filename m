From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeself: 2.3.1 -> 2.4.0
Date: Mon, 30 Apr 2018 21:20:19 +0000
Message-ID: <39753.c385532443@nixpkgs.nixlore.dev>
In-Reply-To: <39753@nixpkgs.nixlore.dev>
References: <39753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39753#issuecomment-385532443
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39753&attempt_id=101bbdf8-8345-4110-9cf8-c02154057501)

Attempted: makeself

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
gzipping man pages under /nix/store/9zykrrybwfpv894b8q1sq7dlg7pcdx1v-makeself-2.4.0/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9zykrrybwfpv894b8q1sq7dlg7pcdx1v-makeself-2.4.0/bin
patching script interpreter paths in /nix/store/9zykrrybwfpv894b8q1sq7dlg7pcdx1v-makeself-2.4.0
/nix/store/9zykrrybwfpv894b8q1sq7dlg7pcdx1v-makeself-2.4.0/bin/makeself: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/9zykrrybwfpv894b8q1sq7dlg7pcdx1v-makeself-2.4.0
```
