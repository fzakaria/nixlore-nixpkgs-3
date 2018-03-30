From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkSSLCert: 1.51.0 -> 1.64.0
Date: Fri, 30 Mar 2018 04:14:49 +0000
Message-ID: <38100.c377440940@nixpkgs.nixlore.dev>
In-Reply-To: <38100@nixpkgs.nixlore.dev>
References: <38100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38100#issuecomment-377440940
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38100&attempt_id=00ac512a-90c9-4dce-8b67-1126c18618d5)

Attempted: checkSSLCert

Partial log (click to expand)
```
install -m 644 check_ssl_cert.1 /nix/store/iim2q3hs1q2b5cb68wn7q768g1fq20nw-check_ssl_cert-1.64.0/share/man/man1/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/iim2q3hs1q2b5cb68wn7q768g1fq20nw-check_ssl_cert-1.64.0
gzipping man pages under /nix/store/iim2q3hs1q2b5cb68wn7q768g1fq20nw-check_ssl_cert-1.64.0/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/iim2q3hs1q2b5cb68wn7q768g1fq20nw-check_ssl_cert-1.64.0/bin
patching script interpreter paths in /nix/store/iim2q3hs1q2b5cb68wn7q768g1fq20nw-check_ssl_cert-1.64.0
/nix/store/iim2q3hs1q2b5cb68wn7q768g1fq20nw-check_ssl_cert-1.64.0/bin/.check_ssl_cert-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/iim2q3hs1q2b5cb68wn7q768g1fq20nw-check_ssl_cert-1.64.0...
/nix/store/iim2q3hs1q2b5cb68wn7q768g1fq20nw-check_ssl_cert-1.64.0
```
