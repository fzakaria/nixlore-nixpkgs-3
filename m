From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix test evaluation in restrict-eval
Date: Wed, 14 Nov 2018 05:34:46 +0000
Message-ID: <50342.c438543544@nixpkgs.nixlore.dev>
In-Reply-To: <50342@nixpkgs.nixlore.dev>
References: <50342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50342#issuecomment-438543544
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50342&attempt_id=c1d5d8df-1453-4a4f-977b-6500d84b1b04)

Attempted: opensmtpd

Partial log (click to expand)
```
shrinking /nix/store/xq5cnzxfw4ad6cmljkfffvs5s134qif0-opensmtpd-6.4.0p2/libexec/opensmtpd/mail.lmtp
shrinking /nix/store/xq5cnzxfw4ad6cmljkfffvs5s134qif0-opensmtpd-6.4.0p2/sbin/smtpctl
shrinking /nix/store/xq5cnzxfw4ad6cmljkfffvs5s134qif0-opensmtpd-6.4.0p2/sbin/smtpd
gzipping man pages under /nix/store/xq5cnzxfw4ad6cmljkfffvs5s134qif0-opensmtpd-6.4.0p2/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xq5cnzxfw4ad6cmljkfffvs5s134qif0-opensmtpd-6.4.0p2/libexec  /nix/store/xq5cnzxfw4ad6cmljkfffvs5s134qif0-opensmtpd-6.4.0p2/bin  /nix/store/xq5cnzxfw4ad6cmljkfffvs5s134qif0-opensmtpd-6.4.0p2/sbin
patching script interpreter paths in /nix/store/xq5cnzxfw4ad6cmljkfffvs5s134qif0-opensmtpd-6.4.0p2
checking for references to /build in /nix/store/xq5cnzxfw4ad6cmljkfffvs5s134qif0-opensmtpd-6.4.0p2...
moving /nix/store/xq5cnzxfw4ad6cmljkfffvs5s134qif0-opensmtpd-6.4.0p2/sbin/* to /nix/store/xq5cnzxfw4ad6cmljkfffvs5s134qif0-opensmtpd-6.4.0p2/bin
/nix/store/xq5cnzxfw4ad6cmljkfffvs5s134qif0-opensmtpd-6.4.0p2
```
