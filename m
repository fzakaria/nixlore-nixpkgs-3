From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php70: 7.0.27 -> 7.0.28
Date: Thu, 01 Mar 2018 16:23:59 +0000
Message-ID: <36174.c369646642@nixpkgs.nixlore.dev>
In-Reply-To: <36174@nixpkgs.nixlore.dev>
References: <36174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36174#issuecomment-369646642
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36174&attempt_id=adca717e-4ab5-4c30-9adc-e33de441425d)

Partial log (click to expand)
```
/nix/store/hl4ag8ipj8aigbyd86xdx04zirqwikzk-php-7.0.28/bin/pecl: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/hl4ag8ipj8aigbyd86xdx04zirqwikzk-php-7.0.28/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/hl4ag8ipj8aigbyd86xdx04zirqwikzk-php-7.0.28/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/hl4ag8ipj8aigbyd86xdx04zirqwikzk-php-7.0.28/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/hl4ag8ipj8aigbyd86xdx04zirqwikzk-php-7.0.28/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/hl4ag8ipj8aigbyd86xdx04zirqwikzk-php-7.0.28/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
moving /nix/store/hl4ag8ipj8aigbyd86xdx04zirqwikzk-php-7.0.28/sbin/* to /nix/store/hl4ag8ipj8aigbyd86xdx04zirqwikzk-php-7.0.28/bin
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/46f7y4a8d2zd3ls6kq312zs46xiapc8n-php-7.0.28-dev
/nix/store/hl4ag8ipj8aigbyd86xdx04zirqwikzk-php-7.0.28
```
