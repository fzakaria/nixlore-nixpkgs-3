From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brotli: 1.0.4 -> 1.0.5
Date: Thu, 28 Jun 2018 03:04:10 +0000
Message-ID: <42701.c400896109@nixpkgs.nixlore.dev>
In-Reply-To: <42701@nixpkgs.nixlore.dev>
References: <42701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42701#issuecomment-400896109
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42701&attempt_id=902bc17f-068b-4610-ab89-d8339d7b21df)

Attempted: brotli

Partial log (click to expand)
```
checking for references to /build in /nix/store/2d89pn1si63ykn73bfvf60xafzpnkgvd-brotli-1.0.5-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/86ncrri99b1h4sw928r7j8qnr5qa2ba7-brotli-1.0.5-lib
shrinking /nix/store/86ncrri99b1h4sw928r7j8qnr5qa2ba7-brotli-1.0.5-lib/lib/libbrotlicommon.so.1.0.5
shrinking /nix/store/86ncrri99b1h4sw928r7j8qnr5qa2ba7-brotli-1.0.5-lib/lib/libbrotlidec.so.1.0.5
shrinking /nix/store/86ncrri99b1h4sw928r7j8qnr5qa2ba7-brotli-1.0.5-lib/lib/libbrotlienc.so.1.0.5
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/86ncrri99b1h4sw928r7j8qnr5qa2ba7-brotli-1.0.5-lib/lib
patching script interpreter paths in /nix/store/86ncrri99b1h4sw928r7j8qnr5qa2ba7-brotli-1.0.5-lib
checking for references to /build in /nix/store/86ncrri99b1h4sw928r7j8qnr5qa2ba7-brotli-1.0.5-lib...
/nix/store/lb7s5rjn0lddgv6yjrqc99989kpr2wsq-brotli-1.0.5
```
