From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brotli: 1.0.2 -> 1.0.3
Date: Mon, 05 Mar 2018 23:50:39 +0000
Message-ID: <36361.c370609448@nixpkgs.nixlore.dev>
In-Reply-To: <36361@nixpkgs.nixlore.dev>
References: <36361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36361#issuecomment-370609448
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36361&attempt_id=b93cc23a-8e80-48d7-871e-3f0ee79d4033)

Partial log (click to expand)
```
checking for references to /build in /nix/store/7pb7bkq6rxv1p0xjpp2mx5x30zncr5f4-brotli-1.0.3-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/axrm20aakrl3mrdp7gjc26bjcgid51p3-brotli-1.0.3-lib
shrinking /nix/store/axrm20aakrl3mrdp7gjc26bjcgid51p3-brotli-1.0.3-lib/lib/libbrotlicommon.so.1.0.3
shrinking /nix/store/axrm20aakrl3mrdp7gjc26bjcgid51p3-brotli-1.0.3-lib/lib/libbrotlidec.so.1.0.3
shrinking /nix/store/axrm20aakrl3mrdp7gjc26bjcgid51p3-brotli-1.0.3-lib/lib/libbrotlienc.so.1.0.3
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/axrm20aakrl3mrdp7gjc26bjcgid51p3-brotli-1.0.3-lib/lib
patching script interpreter paths in /nix/store/axrm20aakrl3mrdp7gjc26bjcgid51p3-brotli-1.0.3-lib
checking for references to /build in /nix/store/axrm20aakrl3mrdp7gjc26bjcgid51p3-brotli-1.0.3-lib...
/nix/store/1abypbixnpri600wnfx09anlpgk9wc6a-brotli-1.0.3
```
