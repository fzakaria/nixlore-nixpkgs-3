From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocserv: init at 0.12.1
Date: Mon, 02 Jul 2018 14:42:32 +0000
Message-ID: <42871.c401828941@nixpkgs.nixlore.dev>
In-Reply-To: <42871@nixpkgs.nixlore.dev>
References: <42871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42871#issuecomment-401828941
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42871&attempt_id=b9e2ffcd-c112-4ecf-aa68-69e4d85efe18)

Attempted: ocserv

Partial log (click to expand)
```
shrinking /nix/store/45777bbjzn41ww7s7v27q14p8l39wi26-ocserv-0.12.1/bin/ocpasswd
shrinking /nix/store/45777bbjzn41ww7s7v27q14p8l39wi26-ocserv-0.12.1/bin/occtl
gzipping man pages under /nix/store/45777bbjzn41ww7s7v27q14p8l39wi26-ocserv-0.12.1/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/45777bbjzn41ww7s7v27q14p8l39wi26-ocserv-0.12.1/lib  /nix/store/45777bbjzn41ww7s7v27q14p8l39wi26-ocserv-0.12.1/bin  /nix/store/45777bbjzn41ww7s7v27q14p8l39wi26-ocserv-0.12.1/sbin
patching script interpreter paths in /nix/store/45777bbjzn41ww7s7v27q14p8l39wi26-ocserv-0.12.1
/nix/store/45777bbjzn41ww7s7v27q14p8l39wi26-ocserv-0.12.1/bin/ocserv-fw: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/45777bbjzn41ww7s7v27q14p8l39wi26-ocserv-0.12.1...
moving /nix/store/45777bbjzn41ww7s7v27q14p8l39wi26-ocserv-0.12.1/sbin/* to /nix/store/45777bbjzn41ww7s7v27q14p8l39wi26-ocserv-0.12.1/bin
/nix/store/45777bbjzn41ww7s7v27q14p8l39wi26-ocserv-0.12.1
```
