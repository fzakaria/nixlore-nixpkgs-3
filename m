From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetds: 1.00.80 -> 1.00.91
Date: Fri, 04 May 2018 20:35:04 +0000
Message-ID: <39963.c386727313@nixpkgs.nixlore.dev>
In-Reply-To: <39963@nixpkgs.nixlore.dev>
References: <39963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39963#issuecomment-386727313
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39963&attempt_id=c185a6bd-c3b2-4a6f-bd72-082c978ca4ef)

Attempted: php56

Partial log (click to expand)
```
/nix/store/5caxczh97n1yzrajarkraa2fjfjzqyls-php-5.6.36/bin/pear: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/5caxczh97n1yzrajarkraa2fjfjzqyls-php-5.6.36/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/5caxczh97n1yzrajarkraa2fjfjzqyls-php-5.6.36/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/5caxczh97n1yzrajarkraa2fjfjzqyls-php-5.6.36...
moving /nix/store/5caxczh97n1yzrajarkraa2fjfjzqyls-php-5.6.36/sbin/* to /nix/store/5caxczh97n1yzrajarkraa2fjfjzqyls-php-5.6.36/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/gql2p2fmly2867g3vpazd4ikkk3vr5qy-php-5.6.36-dev
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/gql2p2fmly2867g3vpazd4ikkk3vr5qy-php-5.6.36-dev
checking for references to /build in /nix/store/gql2p2fmly2867g3vpazd4ikkk3vr5qy-php-5.6.36-dev...
/nix/store/5caxczh97n1yzrajarkraa2fjfjzqyls-php-5.6.36
```
