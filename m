From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkSSLCert: 1.73.0 -> 1.76.0
Date: Sat, 10 Nov 2018 08:21:03 +0000
Message-ID: <50146.c437567413@nixpkgs.nixlore.dev>
In-Reply-To: <50146@nixpkgs.nixlore.dev>
References: <50146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50146#issuecomment-437567413
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50146&attempt_id=7c8a7cc2-827c-490e-b5c9-a52895c7020b)

Attempted: checkSSLCert

Partial log (click to expand)
```
install -m 755 check_ssl_cert /nix/store/iqjpxca324fqrr6zi8nwi9vgbaqlkc3q-check_ssl_cert-1.76.0/bin
mkdir -p /nix/store/iqjpxca324fqrr6zi8nwi9vgbaqlkc3q-check_ssl_cert-1.76.0/share/man/man1
install -m 644 check_ssl_cert.1 /nix/store/iqjpxca324fqrr6zi8nwi9vgbaqlkc3q-check_ssl_cert-1.76.0/share/man/man1/
post-installation fixup
gzipping man pages under /nix/store/iqjpxca324fqrr6zi8nwi9vgbaqlkc3q-check_ssl_cert-1.76.0/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/iqjpxca324fqrr6zi8nwi9vgbaqlkc3q-check_ssl_cert-1.76.0/bin
patching script interpreter paths in /nix/store/iqjpxca324fqrr6zi8nwi9vgbaqlkc3q-check_ssl_cert-1.76.0
/nix/store/iqjpxca324fqrr6zi8nwi9vgbaqlkc3q-check_ssl_cert-1.76.0/bin/.check_ssl_cert-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/iqjpxca324fqrr6zi8nwi9vgbaqlkc3q-check_ssl_cert-1.76.0
```
