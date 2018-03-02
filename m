From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: 7.2.2 -> 7.2.3
Date: Fri, 02 Mar 2018 06:27:06 +0000
Message-ID: <36193.c369833909@nixpkgs.nixlore.dev>
In-Reply-To: <36193@nixpkgs.nixlore.dev>
References: <36193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36193#issuecomment-369833909
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36193&attempt_id=3c1392c1-f255-41ba-898b-12131d34a6d4)

Partial log (click to expand)
```
/nix/store/dpwi272ilhvh70qkmvgxpv1fqnn0rhf5-php-7.2.3/bin/peardev: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/dpwi272ilhvh70qkmvgxpv1fqnn0rhf5-php-7.2.3/bin/pecl: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/dpwi272ilhvh70qkmvgxpv1fqnn0rhf5-php-7.2.3/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/dpwi272ilhvh70qkmvgxpv1fqnn0rhf5-php-7.2.3/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/dpwi272ilhvh70qkmvgxpv1fqnn0rhf5-php-7.2.3/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/dpwi272ilhvh70qkmvgxpv1fqnn0rhf5-php-7.2.3/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
moving /nix/store/dpwi272ilhvh70qkmvgxpv1fqnn0rhf5-php-7.2.3/sbin/* to /nix/store/dpwi272ilhvh70qkmvgxpv1fqnn0rhf5-php-7.2.3/bin
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/wk1989ac8y2gjh87hava7cfk6lv43xyd-php-7.2.3-dev
/nix/store/dpwi272ilhvh70qkmvgxpv1fqnn0rhf5-php-7.2.3
```
