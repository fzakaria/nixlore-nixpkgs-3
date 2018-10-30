From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] Use `meta.tests` to link from packages to the tests that test them
Date: Tue, 30 Oct 2018 12:55:28 +0000
Message-ID: <44439.c434289900@nixpkgs.nixlore.dev>
In-Reply-To: <44439@nixpkgs.nixlore.dev>
References: <44439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44439#issuecomment-434289900
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44439&attempt_id=9c104b26-b6ef-4d86-87be-3b1c6beb7d3e)

Attempted: dovecot, opensmtpd

Partial log (click to expand)
```
shrinking /nix/store/7gj4a8m6zm6rg4x149vq73bzijpd8nza-opensmtpd-6.4.0p1/libexec/opensmtpd/mail.maildir
shrinking /nix/store/7gj4a8m6zm6rg4x149vq73bzijpd8nza-opensmtpd-6.4.0p1/libexec/opensmtpd/mail.lmtp
shrinking /nix/store/7gj4a8m6zm6rg4x149vq73bzijpd8nza-opensmtpd-6.4.0p1/sbin/smtpctl
shrinking /nix/store/7gj4a8m6zm6rg4x149vq73bzijpd8nza-opensmtpd-6.4.0p1/sbin/smtpd
gzipping man pages under /nix/store/7gj4a8m6zm6rg4x149vq73bzijpd8nza-opensmtpd-6.4.0p1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7gj4a8m6zm6rg4x149vq73bzijpd8nza-opensmtpd-6.4.0p1/libexec  /nix/store/7gj4a8m6zm6rg4x149vq73bzijpd8nza-opensmtpd-6.4.0p1/bin  /nix/store/7gj4a8m6zm6rg4x149vq73bzijpd8nza-opensmtpd-6.4.0p1/sbin
patching script interpreter paths in /nix/store/7gj4a8m6zm6rg4x149vq73bzijpd8nza-opensmtpd-6.4.0p1
checking for references to /build in /nix/store/7gj4a8m6zm6rg4x149vq73bzijpd8nza-opensmtpd-6.4.0p1...
moving /nix/store/7gj4a8m6zm6rg4x149vq73bzijpd8nza-opensmtpd-6.4.0p1/sbin/* to /nix/store/7gj4a8m6zm6rg4x149vq73bzijpd8nza-opensmtpd-6.4.0p1/bin
```
