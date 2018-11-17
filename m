From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Fix CVE-2018-17082 (release-18.09)
Date: Sat, 17 Nov 2018 16:34:58 +0000
Message-ID: <50505.c439629729@nixpkgs.nixlore.dev>
In-Reply-To: <50505@nixpkgs.nixlore.dev>
References: <50505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50505#issuecomment-439629729
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50505&attempt_id=dbc612c9-c6f9-4143-91e4-b886e02289e5)

Attempted: php71, php72

Partial log (click to expand)
```
/nix/store/yjhlw50ghvhsb7v3safc2anzkrkhgnv1-php-7.2.12/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/yjhlw50ghvhsb7v3safc2anzkrkhgnv1-php-7.2.12/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/yjhlw50ghvhsb7v3safc2anzkrkhgnv1-php-7.2.12/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/yjhlw50ghvhsb7v3safc2anzkrkhgnv1-php-7.2.12/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/yjhlw50ghvhsb7v3safc2anzkrkhgnv1-php-7.2.12/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
moving /nix/store/yjhlw50ghvhsb7v3safc2anzkrkhgnv1-php-7.2.12/sbin/* to /nix/store/yjhlw50ghvhsb7v3safc2anzkrkhgnv1-php-7.2.12/bin
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/ssl4pbmy9hq1s00dnbpk8gy4hkxzghzy-php-7.2.12-dev
/nix/store/zkf3k16l1wv87rzk2qqjfdvswyaarfg8-php-7.1.24
/nix/store/yjhlw50ghvhsb7v3safc2anzkrkhgnv1-php-7.2.12
```
