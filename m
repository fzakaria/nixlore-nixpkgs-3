From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nullmailer: 2.1 -> 2.2
Date: Sat, 27 Oct 2018 06:33:36 +0000
Message-ID: <49219.c433595758@nixpkgs.nixlore.dev>
In-Reply-To: <49219@nixpkgs.nixlore.dev>
References: <49219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49219#issuecomment-433595758
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49219&attempt_id=5e3728a3-1730-45b3-b45e-67d97f78b113)

Attempted: nullmailer

Partial log (click to expand)
```
shrinking /nix/store/r4w8kha4giy562n81yhxz81vilvdcj7h-nullmailer-2.2/bin/nullmailer-smtpd
shrinking /nix/store/r4w8kha4giy562n81yhxz81vilvdcj7h-nullmailer-2.2/sbin/nullmailer-send
shrinking /nix/store/r4w8kha4giy562n81yhxz81vilvdcj7h-nullmailer-2.2/sbin/nullmailer-queue
shrinking /nix/store/r4w8kha4giy562n81yhxz81vilvdcj7h-nullmailer-2.2/sbin/sendmail
gzipping man pages under /nix/store/r4w8kha4giy562n81yhxz81vilvdcj7h-nullmailer-2.2/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r4w8kha4giy562n81yhxz81vilvdcj7h-nullmailer-2.2/libexec  /nix/store/r4w8kha4giy562n81yhxz81vilvdcj7h-nullmailer-2.2/bin  /nix/store/r4w8kha4giy562n81yhxz81vilvdcj7h-nullmailer-2.2/sbin
patching script interpreter paths in /nix/store/r4w8kha4giy562n81yhxz81vilvdcj7h-nullmailer-2.2
checking for references to /build in /nix/store/r4w8kha4giy562n81yhxz81vilvdcj7h-nullmailer-2.2...
moving /nix/store/r4w8kha4giy562n81yhxz81vilvdcj7h-nullmailer-2.2/sbin/* to /nix/store/r4w8kha4giy562n81yhxz81vilvdcj7h-nullmailer-2.2/bin
```
