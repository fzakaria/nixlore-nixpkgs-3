From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd: 6.4.0p1 -> 6.4.0p2
Date: Wed, 07 Nov 2018 01:19:40 +0000
Message-ID: <49846.c436469107@nixpkgs.nixlore.dev>
In-Reply-To: <49846@nixpkgs.nixlore.dev>
References: <49846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49846#issuecomment-436469107
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49846&attempt_id=2d8545ab-5a2b-4188-ae3a-15a7f16505b3)

Attempted: opensmtpd

Partial log (click to expand)
```
shrinking /nix/store/vyv90gc4i8yf5p3bdjihpms3fi0sk9y9-opensmtpd-6.4.0p2/libexec/opensmtpd/mail.maildir
shrinking /nix/store/vyv90gc4i8yf5p3bdjihpms3fi0sk9y9-opensmtpd-6.4.0p2/sbin/smtpd
shrinking /nix/store/vyv90gc4i8yf5p3bdjihpms3fi0sk9y9-opensmtpd-6.4.0p2/sbin/smtpctl
gzipping man pages under /nix/store/vyv90gc4i8yf5p3bdjihpms3fi0sk9y9-opensmtpd-6.4.0p2/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vyv90gc4i8yf5p3bdjihpms3fi0sk9y9-opensmtpd-6.4.0p2/libexec  /nix/store/vyv90gc4i8yf5p3bdjihpms3fi0sk9y9-opensmtpd-6.4.0p2/bin  /nix/store/vyv90gc4i8yf5p3bdjihpms3fi0sk9y9-opensmtpd-6.4.0p2/sbin
patching script interpreter paths in /nix/store/vyv90gc4i8yf5p3bdjihpms3fi0sk9y9-opensmtpd-6.4.0p2
checking for references to /build in /nix/store/vyv90gc4i8yf5p3bdjihpms3fi0sk9y9-opensmtpd-6.4.0p2...
moving /nix/store/vyv90gc4i8yf5p3bdjihpms3fi0sk9y9-opensmtpd-6.4.0p2/sbin/* to /nix/store/vyv90gc4i8yf5p3bdjihpms3fi0sk9y9-opensmtpd-6.4.0p2/bin
/nix/store/vyv90gc4i8yf5p3bdjihpms3fi0sk9y9-opensmtpd-6.4.0p2
```
