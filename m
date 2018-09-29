From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssocr: init at 2018-08-11
Date: Sat, 29 Sep 2018 06:00:05 +0000
Message-ID: <47287.c425618946@nixpkgs.nixlore.dev>
In-Reply-To: <47287@nixpkgs.nixlore.dev>
References: <47287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47287#issuecomment-425618946
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47287&attempt_id=198a11b6-fb98-45e4-aa19-43707623ecd2)

Attempted: ssocr

Partial log (click to expand)
```
install -s -m 0755 ssocr /nix/store/b1ya5i8gydlkf8wx1wcs1445axxbynbr-ssocr-unstable-2018-08-11/bin/ssocr
install -m 0644 ssocr.1 /nix/store/b1ya5i8gydlkf8wx1wcs1445axxbynbr-ssocr-unstable-2018-08-11/share/man/man1/ssocr.1
gzip -9 /nix/store/b1ya5i8gydlkf8wx1wcs1445axxbynbr-ssocr-unstable-2018-08-11/share/man/man1/ssocr.1
install -m 0644 AUTHORS COPYING INSTALL README THANKS /nix/store/b1ya5i8gydlkf8wx1wcs1445axxbynbr-ssocr-unstable-2018-08-11/share/doc/ssocr
post-installation fixup
gzipping man pages under /nix/store/b1ya5i8gydlkf8wx1wcs1445axxbynbr-ssocr-unstable-2018-08-11/share/man/
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/b1ya5i8gydlkf8wx1wcs1445axxbynbr-ssocr-unstable-2018-08-11/bin
patching script interpreter paths in /nix/store/b1ya5i8gydlkf8wx1wcs1445axxbynbr-ssocr-unstable-2018-08-11
/nix/store/b1ya5i8gydlkf8wx1wcs1445axxbynbr-ssocr-unstable-2018-08-11
```
