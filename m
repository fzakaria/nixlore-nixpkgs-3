From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd: fix interaction with dovecot-2.3.1
Date: Mon, 18 Jun 2018 16:13:49 +0000
Message-ID: <42139.c398109549@nixpkgs.nixlore.dev>
In-Reply-To: <42139@nixpkgs.nixlore.dev>
References: <42139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42139#issuecomment-398109549
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42139&attempt_id=559a4e37-bd3a-4e6f-ba0d-b764756800bc)

Attempted: opensmtpd

Partial log (click to expand)
```
shrinking /nix/store/pcapx63yhnqbl0zp7bbvl6694ksiczsh-opensmtpd-6.0.3p1/sbin/smtpd
shrinking /nix/store/pcapx63yhnqbl0zp7bbvl6694ksiczsh-opensmtpd-6.0.3p1/sbin/smtpctl
shrinking /nix/store/pcapx63yhnqbl0zp7bbvl6694ksiczsh-opensmtpd-6.0.3p1/libexec/opensmtpd/mail.local
shrinking /nix/store/pcapx63yhnqbl0zp7bbvl6694ksiczsh-opensmtpd-6.0.3p1/libexec/opensmtpd/encrypt
gzipping man pages under /nix/store/pcapx63yhnqbl0zp7bbvl6694ksiczsh-opensmtpd-6.0.3p1/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pcapx63yhnqbl0zp7bbvl6694ksiczsh-opensmtpd-6.0.3p1/libexec  /nix/store/pcapx63yhnqbl0zp7bbvl6694ksiczsh-opensmtpd-6.0.3p1/bin  /nix/store/pcapx63yhnqbl0zp7bbvl6694ksiczsh-opensmtpd-6.0.3p1/sbin
patching script interpreter paths in /nix/store/pcapx63yhnqbl0zp7bbvl6694ksiczsh-opensmtpd-6.0.3p1
checking for references to /build in /nix/store/pcapx63yhnqbl0zp7bbvl6694ksiczsh-opensmtpd-6.0.3p1...
moving /nix/store/pcapx63yhnqbl0zp7bbvl6694ksiczsh-opensmtpd-6.0.3p1/sbin/* to /nix/store/pcapx63yhnqbl0zp7bbvl6694ksiczsh-opensmtpd-6.0.3p1/bin
```
