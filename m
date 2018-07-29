From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php71: 7.1.19 -> 7.1.20
Date: Sun, 29 Jul 2018 21:05:46 +0000
Message-ID: <44211.c408705866@nixpkgs.nixlore.dev>
In-Reply-To: <44211@nixpkgs.nixlore.dev>
References: <44211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44211#issuecomment-408705866
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44211&attempt_id=bf6c06aa-1156-4464-a658-a99856dcca8d)

Attempted: php71

Partial log (click to expand)
```
/nix/store/kawnnfl7c5icb2f437f80wi55x7968zs-php-7.1.20/bin/pear: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
/nix/store/kawnnfl7c5icb2f437f80wi55x7968zs-php-7.1.20/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
/nix/store/kawnnfl7c5icb2f437f80wi55x7968zs-php-7.1.20/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/kawnnfl7c5icb2f437f80wi55x7968zs-php-7.1.20...
moving /nix/store/kawnnfl7c5icb2f437f80wi55x7968zs-php-7.1.20/sbin/* to /nix/store/kawnnfl7c5icb2f437f80wi55x7968zs-php-7.1.20/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/450nlnga483f49ggkk5kbx688asr6m34-php-7.1.20-dev
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/450nlnga483f49ggkk5kbx688asr6m34-php-7.1.20-dev
checking for references to /build in /nix/store/450nlnga483f49ggkk5kbx688asr6m34-php-7.1.20-dev...
/nix/store/kawnnfl7c5icb2f437f80wi55x7968zs-php-7.1.20
```
