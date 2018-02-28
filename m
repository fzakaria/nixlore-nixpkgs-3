From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transcrypt: 1.0.2 -> 1.0.3
Date: Wed, 28 Feb 2018 17:43:11 +0000
Message-ID: <36063.c369321013@nixpkgs.nixlore.dev>
In-Reply-To: <36063@nixpkgs.nixlore.dev>
References: <36063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36063#issuecomment-369321013
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36063&attempt_id=d618a041-6593-4635-a234-0cad7e057e27)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/crl9lzs4wh01yfxd84kni1w1ccxa3vs9-transcrypt-1.0.3
gzipping man pages under /nix/store/crl9lzs4wh01yfxd84kni1w1ccxa3vs9-transcrypt-1.0.3/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/crl9lzs4wh01yfxd84kni1w1ccxa3vs9-transcrypt-1.0.3/bin
patching script interpreter paths in /nix/store/crl9lzs4wh01yfxd84kni1w1ccxa3vs9-transcrypt-1.0.3
/nix/store/crl9lzs4wh01yfxd84kni1w1ccxa3vs9-transcrypt-1.0.3/bin/.transcrypt-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/crl9lzs4wh01yfxd84kni1w1ccxa3vs9-transcrypt-1.0.3...
/nix/store/crl9lzs4wh01yfxd84kni1w1ccxa3vs9-transcrypt-1.0.3
```
