From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkSSLCert: 1.76.0 -> 1.78.0
Date: Tue, 20 Nov 2018 02:05:33 +0000
Message-ID: <50814.c440110070@nixpkgs.nixlore.dev>
In-Reply-To: <50814@nixpkgs.nixlore.dev>
References: <50814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50814#issuecomment-440110070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50814&attempt_id=5a39694c-8937-4875-8a4e-e4cc78f211c7)

Attempted: checkSSLCert

Partial log (click to expand)
```
install -m 755 check_ssl_cert /nix/store/yh2807pn8j26zzahkncafcmqlwigkv93-check_ssl_cert-1.78.0/bin
mkdir -p /nix/store/yh2807pn8j26zzahkncafcmqlwigkv93-check_ssl_cert-1.78.0/share/man/man1
install -m 644 check_ssl_cert.1 /nix/store/yh2807pn8j26zzahkncafcmqlwigkv93-check_ssl_cert-1.78.0/share/man/man1/
post-installation fixup
gzipping man pages under /nix/store/yh2807pn8j26zzahkncafcmqlwigkv93-check_ssl_cert-1.78.0/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/yh2807pn8j26zzahkncafcmqlwigkv93-check_ssl_cert-1.78.0/bin
patching script interpreter paths in /nix/store/yh2807pn8j26zzahkncafcmqlwigkv93-check_ssl_cert-1.78.0
/nix/store/yh2807pn8j26zzahkncafcmqlwigkv93-check_ssl_cert-1.78.0/bin/.check_ssl_cert-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/yh2807pn8j26zzahkncafcmqlwigkv93-check_ssl_cert-1.78.0
```
