From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkSSLCert: 1.76.0 -> 1.78.0
Date: Tue, 20 Nov 2018 02:06:08 +0000
Message-ID: <50814.c440110178@nixpkgs.nixlore.dev>
In-Reply-To: <50814@nixpkgs.nixlore.dev>
References: <50814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50814#issuecomment-440110178
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50814&attempt_id=c57b95b8-ccaf-4f59-b8e2-20d1c798732d)

Attempted: checkSSLCert

Partial log (click to expand)
```
install -m 644 check_ssl_cert.1 /nix/store/gafx64q8siiha9wv8h3hdhd64n03inip-check_ssl_cert-1.78.0/share/man/man1/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gafx64q8siiha9wv8h3hdhd64n03inip-check_ssl_cert-1.78.0
gzipping man pages under /nix/store/gafx64q8siiha9wv8h3hdhd64n03inip-check_ssl_cert-1.78.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gafx64q8siiha9wv8h3hdhd64n03inip-check_ssl_cert-1.78.0/bin
patching script interpreter paths in /nix/store/gafx64q8siiha9wv8h3hdhd64n03inip-check_ssl_cert-1.78.0
/nix/store/gafx64q8siiha9wv8h3hdhd64n03inip-check_ssl_cert-1.78.0/bin/.check_ssl_cert-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/gafx64q8siiha9wv8h3hdhd64n03inip-check_ssl_cert-1.78.0...
/nix/store/gafx64q8siiha9wv8h3hdhd64n03inip-check_ssl_cert-1.78.0
```
