From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php71: 7.1.17 -> 7.1.18
Date: Mon, 28 May 2018 17:54:57 +0000
Message-ID: <41145.c392578600@nixpkgs.nixlore.dev>
In-Reply-To: <41145@nixpkgs.nixlore.dev>
References: <41145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41145#issuecomment-392578600
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41145&attempt_id=9e030a65-a9b1-4b39-9570-99a6b18ecc9a)

Attempted: php71

Partial log (click to expand)
```
/nix/store/a1dd6slcybcxpn1jyzcizfyaacj8jkc2-php-7.1.18/bin/pear: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
/nix/store/a1dd6slcybcxpn1jyzcizfyaacj8jkc2-php-7.1.18/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
/nix/store/a1dd6slcybcxpn1jyzcizfyaacj8jkc2-php-7.1.18/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/a1dd6slcybcxpn1jyzcizfyaacj8jkc2-php-7.1.18...
moving /nix/store/a1dd6slcybcxpn1jyzcizfyaacj8jkc2-php-7.1.18/sbin/* to /nix/store/a1dd6slcybcxpn1jyzcizfyaacj8jkc2-php-7.1.18/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/ki45axwlc5whcx9pxkrmaf03jw7ydp8m-php-7.1.18-dev
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ki45axwlc5whcx9pxkrmaf03jw7ydp8m-php-7.1.18-dev
checking for references to /build in /nix/store/ki45axwlc5whcx9pxkrmaf03jw7ydp8m-php-7.1.18-dev...
/nix/store/a1dd6slcybcxpn1jyzcizfyaacj8jkc2-php-7.1.18
```
