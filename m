From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-session-manager: 1.20.0 -> 1.20.1
Date: Sun, 24 Jun 2018 03:53:09 +0000
Message-ID: <42481.c399726995@nixpkgs.nixlore.dev>
In-Reply-To: <42481@nixpkgs.nixlore.dev>
References: <42481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42481#issuecomment-399726995
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42481&attempt_id=36518841-3433-4e97-8b19-2e0b69d6f410)

Attempted: mate.mate-session-manager

Partial log (click to expand)
```
shrinking /nix/store/l1b8j1qclzkv3wrpia6dm9l4wqj920sy-mate-session-manager-1.20.1/bin/.mate-session-properties-wrapped
shrinking /nix/store/l1b8j1qclzkv3wrpia6dm9l4wqj920sy-mate-session-manager-1.20.1/bin/.mate-session-save-wrapped
shrinking /nix/store/l1b8j1qclzkv3wrpia6dm9l4wqj920sy-mate-session-manager-1.20.1/bin/.mate-session-inhibit-wrapped
gzipping man pages under /nix/store/l1b8j1qclzkv3wrpia6dm9l4wqj920sy-mate-session-manager-1.20.1/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l1b8j1qclzkv3wrpia6dm9l4wqj920sy-mate-session-manager-1.20.1/bin
patching script interpreter paths in /nix/store/l1b8j1qclzkv3wrpia6dm9l4wqj920sy-mate-session-manager-1.20.1
/nix/store/l1b8j1qclzkv3wrpia6dm9l4wqj920sy-mate-session-manager-1.20.1/bin/.mate-wm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/l1b8j1qclzkv3wrpia6dm9l4wqj920sy-mate-session-manager-1.20.1...
/nix/store/l1b8j1qclzkv3wrpia6dm9l4wqj920sy-mate-session-manager-1.20.1
```
