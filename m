From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocserv: init at 0.12.1
Date: Fri, 13 Jul 2018 13:49:16 +0000
Message-ID: <42871.c404838985@nixpkgs.nixlore.dev>
In-Reply-To: <42871@nixpkgs.nixlore.dev>
References: <42871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42871#issuecomment-404838985
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42871&attempt_id=01ba6766-c59f-4d94-a6c0-86517585f774)

Attempted: ocserv

Partial log (click to expand)
```
shrinking /nix/store/1sdnq4gxwmcjgn3vkcyax76ywfr3bdk9-ocserv-0.12.1/bin/ocpasswd
shrinking /nix/store/1sdnq4gxwmcjgn3vkcyax76ywfr3bdk9-ocserv-0.12.1/bin/occtl
gzipping man pages under /nix/store/1sdnq4gxwmcjgn3vkcyax76ywfr3bdk9-ocserv-0.12.1/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1sdnq4gxwmcjgn3vkcyax76ywfr3bdk9-ocserv-0.12.1/bin  /nix/store/1sdnq4gxwmcjgn3vkcyax76ywfr3bdk9-ocserv-0.12.1/sbin
patching script interpreter paths in /nix/store/1sdnq4gxwmcjgn3vkcyax76ywfr3bdk9-ocserv-0.12.1
/nix/store/1sdnq4gxwmcjgn3vkcyax76ywfr3bdk9-ocserv-0.12.1/bin/ocserv-fw: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/1sdnq4gxwmcjgn3vkcyax76ywfr3bdk9-ocserv-0.12.1...
moving /nix/store/1sdnq4gxwmcjgn3vkcyax76ywfr3bdk9-ocserv-0.12.1/sbin/* to /nix/store/1sdnq4gxwmcjgn3vkcyax76ywfr3bdk9-ocserv-0.12.1/bin
/nix/store/1sdnq4gxwmcjgn3vkcyax76ywfr3bdk9-ocserv-0.12.1
```
