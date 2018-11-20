From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkSSLCert: 1.76.0 -> 1.78.0
Date: Tue, 20 Nov 2018 02:05:41 +0000
Message-ID: <50814.c440110098@nixpkgs.nixlore.dev>
In-Reply-To: <50814@nixpkgs.nixlore.dev>
References: <50814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50814#issuecomment-440110098
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50814&attempt_id=ad0ac6ab-3247-4303-b21b-eb1ff9c5ad36)

Attempted: checkSSLCert

Partial log (click to expand)
```
install -m 644 check_ssl_cert.1 /nix/store/l59ra41wm6wrfqaggi980746bbzniqrv-check_ssl_cert-1.78.0/share/man/man1/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l59ra41wm6wrfqaggi980746bbzniqrv-check_ssl_cert-1.78.0
gzipping man pages under /nix/store/l59ra41wm6wrfqaggi980746bbzniqrv-check_ssl_cert-1.78.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l59ra41wm6wrfqaggi980746bbzniqrv-check_ssl_cert-1.78.0/bin
patching script interpreter paths in /nix/store/l59ra41wm6wrfqaggi980746bbzniqrv-check_ssl_cert-1.78.0
/nix/store/l59ra41wm6wrfqaggi980746bbzniqrv-check_ssl_cert-1.78.0/bin/.check_ssl_cert-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/l59ra41wm6wrfqaggi980746bbzniqrv-check_ssl_cert-1.78.0...
/nix/store/l59ra41wm6wrfqaggi980746bbzniqrv-check_ssl_cert-1.78.0
```
