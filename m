From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: 331 -> 332
Date: Tue, 17 Apr 2018 01:19:57 +0000
Message-ID: <39028.c381799015@nixpkgs.nixlore.dev>
In-Reply-To: <39028@nixpkgs.nixlore.dev>
References: <39028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39028#issuecomment-381799015
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39028&attempt_id=a010671b-5cfe-4ac5-873a-e22ac2390c41)

Attempted: xterm

Partial log (click to expand)
```
Completed installation of executables and documentation.
Use "make install-ti" to install terminfo description.
post-installation fixup
gzipping man pages under /nix/store/sdja4wihm2f6yy22xgamp1zwgaf19gd2-xterm-332/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/sdja4wihm2f6yy22xgamp1zwgaf19gd2-xterm-332/lib  /nix/store/sdja4wihm2f6yy22xgamp1zwgaf19gd2-xterm-332/bin
patching script interpreter paths in /nix/store/sdja4wihm2f6yy22xgamp1zwgaf19gd2-xterm-332
/nix/store/sdja4wihm2f6yy22xgamp1zwgaf19gd2-xterm-332/bin/.uxterm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/sdja4wihm2f6yy22xgamp1zwgaf19gd2-xterm-332/bin/.koi8rxterm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/sdja4wihm2f6yy22xgamp1zwgaf19gd2-xterm-332
```
