From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Opensmtpd backport fix
Date: Thu, 21 Jun 2018 10:23:59 +0000
Message-ID: <42322.c399053195@nixpkgs.nixlore.dev>
In-Reply-To: <42322@nixpkgs.nixlore.dev>
References: <42322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42322#issuecomment-399053195
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42322&attempt_id=65e95261-a99d-4898-9170-fe585df8f20d)

Attempted: opensmtpd

Partial log (click to expand)
```
shrinking /nix/store/gh8wihnmczln0zly5d4609mp1m8yzhi7-opensmtpd-6.0.2p1/libexec/opensmtpd/encrypt
shrinking /nix/store/gh8wihnmczln0zly5d4609mp1m8yzhi7-opensmtpd-6.0.2p1/libexec/opensmtpd/mail.local
shrinking /nix/store/gh8wihnmczln0zly5d4609mp1m8yzhi7-opensmtpd-6.0.2p1/sbin/smtpctl
shrinking /nix/store/gh8wihnmczln0zly5d4609mp1m8yzhi7-opensmtpd-6.0.2p1/sbin/smtpd
gzipping man pages under /nix/store/gh8wihnmczln0zly5d4609mp1m8yzhi7-opensmtpd-6.0.2p1/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gh8wihnmczln0zly5d4609mp1m8yzhi7-opensmtpd-6.0.2p1/libexec  /nix/store/gh8wihnmczln0zly5d4609mp1m8yzhi7-opensmtpd-6.0.2p1/bin  /nix/store/gh8wihnmczln0zly5d4609mp1m8yzhi7-opensmtpd-6.0.2p1/sbin
patching script interpreter paths in /nix/store/gh8wihnmczln0zly5d4609mp1m8yzhi7-opensmtpd-6.0.2p1
checking for references to /build in /nix/store/gh8wihnmczln0zly5d4609mp1m8yzhi7-opensmtpd-6.0.2p1...
moving /nix/store/gh8wihnmczln0zly5d4609mp1m8yzhi7-opensmtpd-6.0.2p1/sbin/* to /nix/store/gh8wihnmczln0zly5d4609mp1m8yzhi7-opensmtpd-6.0.2p1/bin
```
