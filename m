From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php70: 7.0.27 -> 7.0.28
Date: Thu, 01 Mar 2018 16:35:13 +0000
Message-ID: <36174.c369650447@nixpkgs.nixlore.dev>
In-Reply-To: <36174@nixpkgs.nixlore.dev>
References: <36174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36174#issuecomment-369650447
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36174&attempt_id=6b423c0c-e49a-4fa7-bebb-96e5401a8f50)

Partial log (click to expand)
```
/nix/store/4cj80q0yr6ylm90vyrhbmbzh1kncg50i-php-7.0.28/bin/pear: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/4cj80q0yr6ylm90vyrhbmbzh1kncg50i-php-7.0.28/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/4cj80q0yr6ylm90vyrhbmbzh1kncg50i-php-7.0.28/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/4cj80q0yr6ylm90vyrhbmbzh1kncg50i-php-7.0.28...
moving /nix/store/4cj80q0yr6ylm90vyrhbmbzh1kncg50i-php-7.0.28/sbin/* to /nix/store/4cj80q0yr6ylm90vyrhbmbzh1kncg50i-php-7.0.28/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/2x1smzx9y0xr5g7x9lc7rjxr387lll16-php-7.0.28-dev
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/2x1smzx9y0xr5g7x9lc7rjxr387lll16-php-7.0.28-dev
checking for references to /build in /nix/store/2x1smzx9y0xr5g7x9lc7rjxr387lll16-php-7.0.28-dev...
/nix/store/4cj80q0yr6ylm90vyrhbmbzh1kncg50i-php-7.0.28
```
