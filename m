From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd: fix interaction with dovecot-2.3.1
Date: Sun, 17 Jun 2018 21:27:59 +0000
Message-ID: <42139.c397907729@nixpkgs.nixlore.dev>
In-Reply-To: <42139@nixpkgs.nixlore.dev>
References: <42139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42139#issuecomment-397907729
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42139&attempt_id=bdd0c7f2-9d3c-416c-a72b-c0a3e5879569)

Attempted: opensmtpd

Partial log (click to expand)
```
shrinking /nix/store/884mpjk83fsq4ayf53jzh39a271dch9l-opensmtpd-6.0.3p1/libexec/opensmtpd/mail.local
shrinking /nix/store/884mpjk83fsq4ayf53jzh39a271dch9l-opensmtpd-6.0.3p1/sbin/smtpctl
shrinking /nix/store/884mpjk83fsq4ayf53jzh39a271dch9l-opensmtpd-6.0.3p1/sbin/smtpd
gzipping man pages under /nix/store/884mpjk83fsq4ayf53jzh39a271dch9l-opensmtpd-6.0.3p1/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/884mpjk83fsq4ayf53jzh39a271dch9l-opensmtpd-6.0.3p1/libexec  /nix/store/884mpjk83fsq4ayf53jzh39a271dch9l-opensmtpd-6.0.3p1/bin  /nix/store/884mpjk83fsq4ayf53jzh39a271dch9l-opensmtpd-6.0.3p1/sbin
patching script interpreter paths in /nix/store/884mpjk83fsq4ayf53jzh39a271dch9l-opensmtpd-6.0.3p1
checking for references to /build in /nix/store/884mpjk83fsq4ayf53jzh39a271dch9l-opensmtpd-6.0.3p1...
moving /nix/store/884mpjk83fsq4ayf53jzh39a271dch9l-opensmtpd-6.0.3p1/sbin/* to /nix/store/884mpjk83fsq4ayf53jzh39a271dch9l-opensmtpd-6.0.3p1/bin
/nix/store/884mpjk83fsq4ayf53jzh39a271dch9l-opensmtpd-6.0.3p1
```
