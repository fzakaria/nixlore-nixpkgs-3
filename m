From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkSSLCert: 1.72.0 -> 1.73.0
Date: Thu, 04 Oct 2018 04:43:17 +0000
Message-ID: <47843.c426883567@nixpkgs.nixlore.dev>
In-Reply-To: <47843@nixpkgs.nixlore.dev>
References: <47843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47843#issuecomment-426883567
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47843&attempt_id=16ccb9c1-55bb-4e4c-a813-7398b8c6946c)

Attempted: checkSSLCert

Partial log (click to expand)
```
install -m 644 check_ssl_cert.1 /nix/store/zhakkxhgg2kbmrx8sdr8z3977jxnlb4r-check_ssl_cert-1.73.0/share/man/man1/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zhakkxhgg2kbmrx8sdr8z3977jxnlb4r-check_ssl_cert-1.73.0
gzipping man pages under /nix/store/zhakkxhgg2kbmrx8sdr8z3977jxnlb4r-check_ssl_cert-1.73.0/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zhakkxhgg2kbmrx8sdr8z3977jxnlb4r-check_ssl_cert-1.73.0/bin
patching script interpreter paths in /nix/store/zhakkxhgg2kbmrx8sdr8z3977jxnlb4r-check_ssl_cert-1.73.0
/nix/store/zhakkxhgg2kbmrx8sdr8z3977jxnlb4r-check_ssl_cert-1.73.0/bin/.check_ssl_cert-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/zhakkxhgg2kbmrx8sdr8z3977jxnlb4r-check_ssl_cert-1.73.0...
/nix/store/zhakkxhgg2kbmrx8sdr8z3977jxnlb4r-check_ssl_cert-1.73.0
```
