From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd: 6.0.2p1 -> 6.0.3p1
Date: Sun, 03 Jun 2018 23:19:55 +0000
Message-ID: <41434.c394199879@nixpkgs.nixlore.dev>
In-Reply-To: <41434@nixpkgs.nixlore.dev>
References: <41434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41434#issuecomment-394199879
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41434&attempt_id=34dacaa6-3a94-49e0-bab2-ea1189507f5f)

Attempted: opensmtpd

Partial log (click to expand)
```
shrinking /nix/store/n222rgf0zh28zams86pwlrhvy13n3cxw-opensmtpd-6.0.3p1/libexec/opensmtpd/mail.local
shrinking /nix/store/n222rgf0zh28zams86pwlrhvy13n3cxw-opensmtpd-6.0.3p1/sbin/smtpctl
shrinking /nix/store/n222rgf0zh28zams86pwlrhvy13n3cxw-opensmtpd-6.0.3p1/sbin/smtpd
gzipping man pages under /nix/store/n222rgf0zh28zams86pwlrhvy13n3cxw-opensmtpd-6.0.3p1/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n222rgf0zh28zams86pwlrhvy13n3cxw-opensmtpd-6.0.3p1/libexec  /nix/store/n222rgf0zh28zams86pwlrhvy13n3cxw-opensmtpd-6.0.3p1/bin  /nix/store/n222rgf0zh28zams86pwlrhvy13n3cxw-opensmtpd-6.0.3p1/sbin
patching script interpreter paths in /nix/store/n222rgf0zh28zams86pwlrhvy13n3cxw-opensmtpd-6.0.3p1
checking for references to /build in /nix/store/n222rgf0zh28zams86pwlrhvy13n3cxw-opensmtpd-6.0.3p1...
moving /nix/store/n222rgf0zh28zams86pwlrhvy13n3cxw-opensmtpd-6.0.3p1/sbin/* to /nix/store/n222rgf0zh28zams86pwlrhvy13n3cxw-opensmtpd-6.0.3p1/bin
/nix/store/n222rgf0zh28zams86pwlrhvy13n3cxw-opensmtpd-6.0.3p1
```
