From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Opensmtpd backport fix
Date: Thu, 21 Jun 2018 10:26:20 +0000
Message-ID: <42322.c399053761@nixpkgs.nixlore.dev>
In-Reply-To: <42322@nixpkgs.nixlore.dev>
References: <42322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42322#issuecomment-399053761
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42322&attempt_id=b8de8c68-4356-45c0-b6a6-67452362b5da)

Attempted: opensmtpd

Partial log (click to expand)
```
shrinking /nix/store/13yrfk608hkq9y4hip2fm9kdqkyi66ls-opensmtpd-6.0.2p1/libexec/opensmtpd/mail.local
shrinking /nix/store/13yrfk608hkq9y4hip2fm9kdqkyi66ls-opensmtpd-6.0.2p1/sbin/smtpctl
shrinking /nix/store/13yrfk608hkq9y4hip2fm9kdqkyi66ls-opensmtpd-6.0.2p1/sbin/smtpd
gzipping man pages under /nix/store/13yrfk608hkq9y4hip2fm9kdqkyi66ls-opensmtpd-6.0.2p1/share/man/
strip is /nix/store/ppn001bfygzlqx4h50n9zgxc3kqv2d6k-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/13yrfk608hkq9y4hip2fm9kdqkyi66ls-opensmtpd-6.0.2p1/libexec  /nix/store/13yrfk608hkq9y4hip2fm9kdqkyi66ls-opensmtpd-6.0.2p1/bin  /nix/store/13yrfk608hkq9y4hip2fm9kdqkyi66ls-opensmtpd-6.0.2p1/sbin
patching script interpreter paths in /nix/store/13yrfk608hkq9y4hip2fm9kdqkyi66ls-opensmtpd-6.0.2p1
checking for references to /build in /nix/store/13yrfk608hkq9y4hip2fm9kdqkyi66ls-opensmtpd-6.0.2p1...
moving /nix/store/13yrfk608hkq9y4hip2fm9kdqkyi66ls-opensmtpd-6.0.2p1/sbin/* to /nix/store/13yrfk608hkq9y4hip2fm9kdqkyi66ls-opensmtpd-6.0.2p1/bin
/nix/store/13yrfk608hkq9y4hip2fm9kdqkyi66ls-opensmtpd-6.0.2p1
```
