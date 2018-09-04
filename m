From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.8.24 -> 1.8.25
Date: Tue, 04 Sep 2018 19:58:49 +0000
Message-ID: <46057.c418498248@nixpkgs.nixlore.dev>
In-Reply-To: <46057@nixpkgs.nixlore.dev>
References: <46057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46057#issuecomment-418498248
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46057&attempt_id=c11fa0f4-4c6f-415b-9571-b77ef50d05d2)

Attempted: sudo

Partial log (click to expand)
```
shrinking /nix/store/xsa64c7wg9srwdxb98lqypbsnb4qnrq7-sudo-1.8.25/bin/sudo
shrinking /nix/store/xsa64c7wg9srwdxb98lqypbsnb4qnrq7-sudo-1.8.25/bin/sudoreplay
shrinking /nix/store/xsa64c7wg9srwdxb98lqypbsnb4qnrq7-sudo-1.8.25/sbin/visudo
gzipping man pages under /nix/store/xsa64c7wg9srwdxb98lqypbsnb4qnrq7-sudo-1.8.25/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xsa64c7wg9srwdxb98lqypbsnb4qnrq7-sudo-1.8.25/libexec  /nix/store/xsa64c7wg9srwdxb98lqypbsnb4qnrq7-sudo-1.8.25/bin  /nix/store/xsa64c7wg9srwdxb98lqypbsnb4qnrq7-sudo-1.8.25/sbin
patching script interpreter paths in /nix/store/xsa64c7wg9srwdxb98lqypbsnb4qnrq7-sudo-1.8.25
checking for references to /build in /nix/store/xsa64c7wg9srwdxb98lqypbsnb4qnrq7-sudo-1.8.25...
moving /nix/store/xsa64c7wg9srwdxb98lqypbsnb4qnrq7-sudo-1.8.25/sbin/* to /nix/store/xsa64c7wg9srwdxb98lqypbsnb4qnrq7-sudo-1.8.25/bin
/nix/store/xsa64c7wg9srwdxb98lqypbsnb4qnrq7-sudo-1.8.25
```
