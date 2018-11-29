From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 0.56.12 -> 0.56.15 (70.0.3538.77 -> 70.0.3538.110)
Date: Thu, 29 Nov 2018 01:48:18 +0000
Message-ID: <51194.c442675056@nixpkgs.nixlore.dev>
In-Reply-To: <51194@nixpkgs.nixlore.dev>
References: <51194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51194#issuecomment-442675056
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51194&attempt_id=a2eb6ad7-8be2-4b4e-b6e4-8d8d4abaa8ed)

Attempted: brave

Partial log (click to expand)
```
hicolorPreFixupPhase
post-installation fixup
Wrapping program /nix/store/z5vxbkxb9dqkhhq1srm61qk4kp14r4s0-brave-0.56.15/bin/brave
gzipping man pages under /nix/store/z5vxbkxb9dqkhhq1srm61qk4kp14r4s0-brave-0.56.15/share/man/
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z5vxbkxb9dqkhhq1srm61qk4kp14r4s0-brave-0.56.15/bin
patching script interpreter paths in /nix/store/z5vxbkxb9dqkhhq1srm61qk4kp14r4s0-brave-0.56.15
/nix/store/z5vxbkxb9dqkhhq1srm61qk4kp14r4s0-brave-0.56.15/opt/brave.com/brave/cron/brave-browser: interpreter directive changed from "/bin/sh" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/z5vxbkxb9dqkhhq1srm61qk4kp14r4s0-brave-0.56.15...
/nix/store/z5vxbkxb9dqkhhq1srm61qk4kp14r4s0-brave-0.56.15
```
