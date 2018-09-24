From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpPackages.phpc(bf|s): 3.3.1 -> 3.3.2
Date: Mon, 24 Sep 2018 15:40:45 +0000
Message-ID: <47272.c424021240@nixpkgs.nixlore.dev>
In-Reply-To: <47272@nixpkgs.nixlore.dev>
References: <47272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47272#issuecomment-424021240
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47272&attempt_id=2f717e93-e333-49e0-a0c3-a1bc7c04455d)

Attempted: phpPackages.phpcbf, phpPackages.phpcs

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/wcmw5llxjza4zs6gyab366gfk8m4vg76-php-7.2.10-dev
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/wcmw5llxjza4zs6gyab366gfk8m4vg76-php-7.2.10-dev
checking for references to /build in /nix/store/wcmw5llxjza4zs6gyab366gfk8m4vg76-php-7.2.10-dev...
building '/nix/store/6m54kwnl10jzagi52i4y2xccfh4bdqn1-phpcbf-3.3.2.drv'...
building '/nix/store/0fkl6vg0k7h9gsrjn4yqy4zyk1q5r6b9-phpcs-3.3.2.drv'...
installing
installing
/nix/store/6hs6rg7qycb2qd1av8v1bfvhxjz7lix6-phpcbf-3.3.2
/nix/store/2gwignrys6drpizh8pv0c6i30ws2ydql-phpcs-3.3.2
```
