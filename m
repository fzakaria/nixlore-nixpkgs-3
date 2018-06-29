From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: 2.3.1 -> 2.3.2
Date: Fri, 29 Jun 2018 16:43:50 +0000
Message-ID: <42779.c401410033@nixpkgs.nixlore.dev>
In-Reply-To: <42779@nixpkgs.nixlore.dev>
References: <42779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42779#issuecomment-401410033
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42779&attempt_id=69bc3682-6122-4b0e-981c-8482f887a6c9)

Attempted: dovecot

Partial log (click to expand)
```
shrinking /nix/store/g5yyx1bfnf6pia7af50zhhlk1lwssd2p-dovecot-2.3.2/bin/doveconf
shrinking /nix/store/g5yyx1bfnf6pia7af50zhhlk1lwssd2p-dovecot-2.3.2/bin/doveadm
gzipping man pages under /nix/store/g5yyx1bfnf6pia7af50zhhlk1lwssd2p-dovecot-2.3.2/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g5yyx1bfnf6pia7af50zhhlk1lwssd2p-dovecot-2.3.2/lib  /nix/store/g5yyx1bfnf6pia7af50zhhlk1lwssd2p-dovecot-2.3.2/libexec  /nix/store/g5yyx1bfnf6pia7af50zhhlk1lwssd2p-dovecot-2.3.2/bin  /nix/store/g5yyx1bfnf6pia7af50zhhlk1lwssd2p-dovecot-2.3.2/sbin
patching script interpreter paths in /nix/store/g5yyx1bfnf6pia7af50zhhlk1lwssd2p-dovecot-2.3.2
/nix/store/g5yyx1bfnf6pia7af50zhhlk1lwssd2p-dovecot-2.3.2/libexec/dovecot/decode2text.sh: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/g5yyx1bfnf6pia7af50zhhlk1lwssd2p-dovecot-2.3.2...
moving /nix/store/g5yyx1bfnf6pia7af50zhhlk1lwssd2p-dovecot-2.3.2/sbin/* to /nix/store/g5yyx1bfnf6pia7af50zhhlk1lwssd2p-dovecot-2.3.2/bin
/nix/store/g5yyx1bfnf6pia7af50zhhlk1lwssd2p-dovecot-2.3.2
```
