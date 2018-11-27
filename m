From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: 7.2.11 -> 7.2.12, 7.1.23 -> 7.1.24 (CVE-2018-17082)
Date: Tue, 27 Nov 2018 16:28:32 +0000
Message-ID: <51091.c442123425@nixpkgs.nixlore.dev>
In-Reply-To: <51091@nixpkgs.nixlore.dev>
References: <51091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51091#issuecomment-442123425
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51091&attempt_id=c857daca-9d26-437d-919a-a85f8f97f09c)

Attempted: php71, php72

Partial log (click to expand)
```
/nix/store/ibrbj895d8wlqi90qphb31yswbplfsx9-php-7.2.12/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/sv35yjk452mggg76bz94nppibj96a66h-bash-4.4-p23/bin/sh"
/nix/store/ibrbj895d8wlqi90qphb31yswbplfsx9-php-7.2.12/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/sv35yjk452mggg76bz94nppibj96a66h-bash-4.4-p23/bin/sh"
/nix/store/ibrbj895d8wlqi90qphb31yswbplfsx9-php-7.2.12/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/sv35yjk452mggg76bz94nppibj96a66h-bash-4.4-p23/bin/sh"
/nix/store/ibrbj895d8wlqi90qphb31yswbplfsx9-php-7.2.12/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/sv35yjk452mggg76bz94nppibj96a66h-bash-4.4-p23/bin/sh"
/nix/store/ibrbj895d8wlqi90qphb31yswbplfsx9-php-7.2.12/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/sv35yjk452mggg76bz94nppibj96a66h-bash-4.4-p23/bin/sh"
moving /nix/store/ibrbj895d8wlqi90qphb31yswbplfsx9-php-7.2.12/sbin/* to /nix/store/ibrbj895d8wlqi90qphb31yswbplfsx9-php-7.2.12/bin
strip is /nix/store/mvpvjar6m4jpjcz48715w2pax53djv6g-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/jfldgm1j685izsf134hhh55hzc7r1z7p-php-7.2.12-dev
/nix/store/zaksw0gihzik28y445h6jyqkwjlfmajj-php-7.1.24
/nix/store/ibrbj895d8wlqi90qphb31yswbplfsx9-php-7.2.12
```
