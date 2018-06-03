From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd: 6.0.2p1 -> 6.0.3p1
Date: Sun, 03 Jun 2018 23:12:31 +0000
Message-ID: <41434.c394199433@nixpkgs.nixlore.dev>
In-Reply-To: <41434@nixpkgs.nixlore.dev>
References: <41434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41434#issuecomment-394199433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41434&attempt_id=4bdd526b-dff3-4105-af74-9edff5a39f71)

Attempted: opensmtpd

Partial log (click to expand)
```
shrinking /nix/store/d81wr7hqg2zw150fj02k41d2mwilsxcx-opensmtpd-6.0.3p1/sbin/smtpd
shrinking /nix/store/d81wr7hqg2zw150fj02k41d2mwilsxcx-opensmtpd-6.0.3p1/sbin/smtpctl
shrinking /nix/store/d81wr7hqg2zw150fj02k41d2mwilsxcx-opensmtpd-6.0.3p1/libexec/opensmtpd/mail.local
shrinking /nix/store/d81wr7hqg2zw150fj02k41d2mwilsxcx-opensmtpd-6.0.3p1/libexec/opensmtpd/encrypt
gzipping man pages under /nix/store/d81wr7hqg2zw150fj02k41d2mwilsxcx-opensmtpd-6.0.3p1/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d81wr7hqg2zw150fj02k41d2mwilsxcx-opensmtpd-6.0.3p1/libexec  /nix/store/d81wr7hqg2zw150fj02k41d2mwilsxcx-opensmtpd-6.0.3p1/bin  /nix/store/d81wr7hqg2zw150fj02k41d2mwilsxcx-opensmtpd-6.0.3p1/sbin
patching script interpreter paths in /nix/store/d81wr7hqg2zw150fj02k41d2mwilsxcx-opensmtpd-6.0.3p1
checking for references to /build in /nix/store/d81wr7hqg2zw150fj02k41d2mwilsxcx-opensmtpd-6.0.3p1...
moving /nix/store/d81wr7hqg2zw150fj02k41d2mwilsxcx-opensmtpd-6.0.3p1/sbin/* to /nix/store/d81wr7hqg2zw150fj02k41d2mwilsxcx-opensmtpd-6.0.3p1/bin
```
