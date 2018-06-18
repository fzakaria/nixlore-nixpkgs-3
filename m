From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Opensmtpd dovecot fix backport
Date: Mon, 18 Jun 2018 16:26:47 +0000
Message-ID: <42168.c398113598@nixpkgs.nixlore.dev>
In-Reply-To: <42168@nixpkgs.nixlore.dev>
References: <42168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42168#issuecomment-398113598
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42168&attempt_id=c054c2ed-eb44-4c79-89a4-1df7ac991817)

Attempted: opensmtpd

Partial log (click to expand)
```
shrinking /nix/store/5pvi60vqd00mj4ly5si1v6pvfhh08445-opensmtpd-6.0.3p1/sbin/smtpd
shrinking /nix/store/5pvi60vqd00mj4ly5si1v6pvfhh08445-opensmtpd-6.0.3p1/sbin/smtpctl
shrinking /nix/store/5pvi60vqd00mj4ly5si1v6pvfhh08445-opensmtpd-6.0.3p1/libexec/opensmtpd/mail.local
shrinking /nix/store/5pvi60vqd00mj4ly5si1v6pvfhh08445-opensmtpd-6.0.3p1/libexec/opensmtpd/encrypt
gzipping man pages under /nix/store/5pvi60vqd00mj4ly5si1v6pvfhh08445-opensmtpd-6.0.3p1/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5pvi60vqd00mj4ly5si1v6pvfhh08445-opensmtpd-6.0.3p1/libexec  /nix/store/5pvi60vqd00mj4ly5si1v6pvfhh08445-opensmtpd-6.0.3p1/bin  /nix/store/5pvi60vqd00mj4ly5si1v6pvfhh08445-opensmtpd-6.0.3p1/sbin
patching script interpreter paths in /nix/store/5pvi60vqd00mj4ly5si1v6pvfhh08445-opensmtpd-6.0.3p1
checking for references to /build in /nix/store/5pvi60vqd00mj4ly5si1v6pvfhh08445-opensmtpd-6.0.3p1...
moving /nix/store/5pvi60vqd00mj4ly5si1v6pvfhh08445-opensmtpd-6.0.3p1/sbin/* to /nix/store/5pvi60vqd00mj4ly5si1v6pvfhh08445-opensmtpd-6.0.3p1/bin
```
