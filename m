From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd: 6.4.0p1 -> 6.4.0p2
Date: Wed, 07 Nov 2018 01:18:30 +0000
Message-ID: <49846.c436468906@nixpkgs.nixlore.dev>
In-Reply-To: <49846@nixpkgs.nixlore.dev>
References: <49846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49846#issuecomment-436468906
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49846&attempt_id=9d8bab4b-f473-4d2f-81ab-d37dedffa0bc)

Attempted: opensmtpd

Partial log (click to expand)
```
shrinking /nix/store/xq5cnzxfw4ad6cmljkfffvs5s134qif0-opensmtpd-6.4.0p2/libexec/opensmtpd/mail.lmtp
shrinking /nix/store/xq5cnzxfw4ad6cmljkfffvs5s134qif0-opensmtpd-6.4.0p2/sbin/smtpctl
shrinking /nix/store/xq5cnzxfw4ad6cmljkfffvs5s134qif0-opensmtpd-6.4.0p2/sbin/smtpd
/nix/store/xq5cnzxfw4ad6cmljkfffvs5s134qif0-opensmtpd-6.4.0p2
gzipping man pages under /nix/store/xq5cnzxfw4ad6cmljkfffvs5s134qif0-opensmtpd-6.4.0p2/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xq5cnzxfw4ad6cmljkfffvs5s134qif0-opensmtpd-6.4.0p2/libexec  /nix/store/xq5cnzxfw4ad6cmljkfffvs5s134qif0-opensmtpd-6.4.0p2/bin  /nix/store/xq5cnzxfw4ad6cmljkfffvs5s134qif0-opensmtpd-6.4.0p2/sbin
patching script interpreter paths in /nix/store/xq5cnzxfw4ad6cmljkfffvs5s134qif0-opensmtpd-6.4.0p2
checking for references to /build in /nix/store/xq5cnzxfw4ad6cmljkfffvs5s134qif0-opensmtpd-6.4.0p2...
moving /nix/store/xq5cnzxfw4ad6cmljkfffvs5s134qif0-opensmtpd-6.4.0p2/sbin/* to /nix/store/xq5cnzxfw4ad6cmljkfffvs5s134qif0-opensmtpd-6.4.0p2/bin
```
