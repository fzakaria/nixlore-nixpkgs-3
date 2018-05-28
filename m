From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php71: 7.1.17 -> 7.1.18
Date: Mon, 28 May 2018 17:45:17 +0000
Message-ID: <41145.c392577211@nixpkgs.nixlore.dev>
In-Reply-To: <41145@nixpkgs.nixlore.dev>
References: <41145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41145#issuecomment-392577211
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41145&attempt_id=0ec0c70b-3bf3-4c7d-b0bd-09b76b45638a)

Attempted: php71

Partial log (click to expand)
```
/nix/store/p92sg9sikshrz4wwrnzfsjpjkhcgz19x-php-7.1.18/bin/peardev: interpreter directive changed from "/bin/sh" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/sh"
/nix/store/p92sg9sikshrz4wwrnzfsjpjkhcgz19x-php-7.1.18/bin/pecl: interpreter directive changed from "/bin/sh" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/sh"
/nix/store/p92sg9sikshrz4wwrnzfsjpjkhcgz19x-php-7.1.18/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/sh"
/nix/store/p92sg9sikshrz4wwrnzfsjpjkhcgz19x-php-7.1.18/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/sh"
/nix/store/p92sg9sikshrz4wwrnzfsjpjkhcgz19x-php-7.1.18/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/sh"
/nix/store/p92sg9sikshrz4wwrnzfsjpjkhcgz19x-php-7.1.18/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/sh"
moving /nix/store/p92sg9sikshrz4wwrnzfsjpjkhcgz19x-php-7.1.18/sbin/* to /nix/store/p92sg9sikshrz4wwrnzfsjpjkhcgz19x-php-7.1.18/bin
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/fb97cc373hbb0bsn4gpgzazjxg2056k0-php-7.1.18-dev
/nix/store/p92sg9sikshrz4wwrnzfsjpjkhcgz19x-php-7.1.18
```
