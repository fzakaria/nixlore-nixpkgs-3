From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] Use `meta.tests` to link from packages to the tests that test them
Date: Tue, 30 Oct 2018 13:01:52 +0000
Message-ID: <44439.c434291944@nixpkgs.nixlore.dev>
In-Reply-To: <44439@nixpkgs.nixlore.dev>
References: <44439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44439#issuecomment-434291944
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44439&attempt_id=7bb8db4b-7759-4c98-a133-c0b8ca7c2357)

Attempted: dovecot, opensmtpd

Partial log (click to expand)
```
shrinking /nix/store/3bv0id3xags47ayczfy1rwc6aq4bfji0-opensmtpd-6.4.0p1/libexec/opensmtpd/mail.mda
shrinking /nix/store/3bv0id3xags47ayczfy1rwc6aq4bfji0-opensmtpd-6.4.0p1/libexec/opensmtpd/mail.maildir
shrinking /nix/store/3bv0id3xags47ayczfy1rwc6aq4bfji0-opensmtpd-6.4.0p1/libexec/opensmtpd/mail.local
shrinking /nix/store/3bv0id3xags47ayczfy1rwc6aq4bfji0-opensmtpd-6.4.0p1/libexec/opensmtpd/mail.lmtp
gzipping man pages under /nix/store/3bv0id3xags47ayczfy1rwc6aq4bfji0-opensmtpd-6.4.0p1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3bv0id3xags47ayczfy1rwc6aq4bfji0-opensmtpd-6.4.0p1/libexec  /nix/store/3bv0id3xags47ayczfy1rwc6aq4bfji0-opensmtpd-6.4.0p1/bin  /nix/store/3bv0id3xags47ayczfy1rwc6aq4bfji0-opensmtpd-6.4.0p1/sbin
patching script interpreter paths in /nix/store/3bv0id3xags47ayczfy1rwc6aq4bfji0-opensmtpd-6.4.0p1
checking for references to /build in /nix/store/3bv0id3xags47ayczfy1rwc6aq4bfji0-opensmtpd-6.4.0p1...
moving /nix/store/3bv0id3xags47ayczfy1rwc6aq4bfji0-opensmtpd-6.4.0p1/sbin/* to /nix/store/3bv0id3xags47ayczfy1rwc6aq4bfji0-opensmtpd-6.4.0p1/bin
```
