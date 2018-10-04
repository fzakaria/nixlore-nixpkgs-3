From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkSSLCert: 1.72.0 -> 1.73.0
Date: Thu, 04 Oct 2018 04:43:22 +0000
Message-ID: <47843.c426883583@nixpkgs.nixlore.dev>
In-Reply-To: <47843@nixpkgs.nixlore.dev>
References: <47843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47843#issuecomment-426883583
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47843&attempt_id=9ebd1eaa-6422-46c1-a033-035f90453289)

Attempted: checkSSLCert

Partial log (click to expand)
```
install -m 755 check_ssl_cert /nix/store/05l73yyclpmm1g5ag20f8bfa7z74f5wl-check_ssl_cert-1.73.0/bin
mkdir -p /nix/store/05l73yyclpmm1g5ag20f8bfa7z74f5wl-check_ssl_cert-1.73.0/share/man/man1
install -m 644 check_ssl_cert.1 /nix/store/05l73yyclpmm1g5ag20f8bfa7z74f5wl-check_ssl_cert-1.73.0/share/man/man1/
post-installation fixup
gzipping man pages under /nix/store/05l73yyclpmm1g5ag20f8bfa7z74f5wl-check_ssl_cert-1.73.0/share/man/
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/05l73yyclpmm1g5ag20f8bfa7z74f5wl-check_ssl_cert-1.73.0/bin
patching script interpreter paths in /nix/store/05l73yyclpmm1g5ag20f8bfa7z74f5wl-check_ssl_cert-1.73.0
/nix/store/05l73yyclpmm1g5ag20f8bfa7z74f5wl-check_ssl_cert-1.73.0/bin/.check_ssl_cert-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/05l73yyclpmm1g5ag20f8bfa7z74f5wl-check_ssl_cert-1.73.0
```
