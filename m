From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 7.2.8 -> 7.2.10, 7.1.21 -> 7.1.22
Date: Sat, 15 Sep 2018 21:29:17 +0000
Message-ID: <46694.c421637922@nixpkgs.nixlore.dev>
In-Reply-To: <46694@nixpkgs.nixlore.dev>
References: <46694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46694#issuecomment-421637922
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46694&attempt_id=ceb5e5b4-385f-487c-b334-1166edcfcb75)

Attempted: php, php71

Partial log (click to expand)
```
/nix/store/fpyqp40skdiv31b1d4h7rkj67x3f404f-php-7.2.10/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/fpyqp40skdiv31b1d4h7rkj67x3f404f-php-7.2.10/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/fpyqp40skdiv31b1d4h7rkj67x3f404f-php-7.2.10/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/fpyqp40skdiv31b1d4h7rkj67x3f404f-php-7.2.10/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/fpyqp40skdiv31b1d4h7rkj67x3f404f-php-7.2.10/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
moving /nix/store/fpyqp40skdiv31b1d4h7rkj67x3f404f-php-7.2.10/sbin/* to /nix/store/fpyqp40skdiv31b1d4h7rkj67x3f404f-php-7.2.10/bin
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/j4v6dmdf9r0nl7gmb16zlfjnmgxsgqwm-php-7.2.10-dev
/nix/store/fpyqp40skdiv31b1d4h7rkj67x3f404f-php-7.2.10
/nix/store/q6y881ygjbgmdkkqj8yw92n24lmnkszv-php-7.1.22
```
