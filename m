From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd: fix interaction with dovecot-2.3.1
Date: Sun, 17 Jun 2018 21:19:47 +0000
Message-ID: <42139.c397907300@nixpkgs.nixlore.dev>
In-Reply-To: <42139@nixpkgs.nixlore.dev>
References: <42139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42139#issuecomment-397907300
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42139&attempt_id=858670c6-e2b0-4ae6-9d15-9f9c013b0c21)

Attempted: opensmtpd

Partial log (click to expand)
```
shrinking /nix/store/q1rzdyaw6pp301smqy7p1zw2jffypjwv-opensmtpd-6.0.3p1/sbin/smtpd
shrinking /nix/store/q1rzdyaw6pp301smqy7p1zw2jffypjwv-opensmtpd-6.0.3p1/sbin/smtpctl
shrinking /nix/store/q1rzdyaw6pp301smqy7p1zw2jffypjwv-opensmtpd-6.0.3p1/libexec/opensmtpd/mail.local
shrinking /nix/store/q1rzdyaw6pp301smqy7p1zw2jffypjwv-opensmtpd-6.0.3p1/libexec/opensmtpd/encrypt
gzipping man pages under /nix/store/q1rzdyaw6pp301smqy7p1zw2jffypjwv-opensmtpd-6.0.3p1/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q1rzdyaw6pp301smqy7p1zw2jffypjwv-opensmtpd-6.0.3p1/libexec  /nix/store/q1rzdyaw6pp301smqy7p1zw2jffypjwv-opensmtpd-6.0.3p1/bin  /nix/store/q1rzdyaw6pp301smqy7p1zw2jffypjwv-opensmtpd-6.0.3p1/sbin
patching script interpreter paths in /nix/store/q1rzdyaw6pp301smqy7p1zw2jffypjwv-opensmtpd-6.0.3p1
checking for references to /build in /nix/store/q1rzdyaw6pp301smqy7p1zw2jffypjwv-opensmtpd-6.0.3p1...
moving /nix/store/q1rzdyaw6pp301smqy7p1zw2jffypjwv-opensmtpd-6.0.3p1/sbin/* to /nix/store/q1rzdyaw6pp301smqy7p1zw2jffypjwv-opensmtpd-6.0.3p1/bin
```
