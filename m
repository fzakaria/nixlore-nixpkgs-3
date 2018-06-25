From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php71: 7.1.18 -> 7.1.19
Date: Mon, 25 Jun 2018 10:40:09 +0000
Message-ID: <42558.c399908635@nixpkgs.nixlore.dev>
In-Reply-To: <42558@nixpkgs.nixlore.dev>
References: <42558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42558#issuecomment-399908635
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42558&attempt_id=ddbfd872-2740-473d-aa08-bb6c3398d0fb)

Attempted: php71

Partial log (click to expand)
```
/nix/store/bqkri8ilhpgvsn6hrb95filhllrjgaqr-php-7.1.19/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/bqkri8ilhpgvsn6hrb95filhllrjgaqr-php-7.1.19/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/bqkri8ilhpgvsn6hrb95filhllrjgaqr-php-7.1.19/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/bqkri8ilhpgvsn6hrb95filhllrjgaqr-php-7.1.19...
moving /nix/store/bqkri8ilhpgvsn6hrb95filhllrjgaqr-php-7.1.19/sbin/* to /nix/store/bqkri8ilhpgvsn6hrb95filhllrjgaqr-php-7.1.19/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/9c89zh67va9w8manf44vqclka8pws78z-php-7.1.19-dev
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/9c89zh67va9w8manf44vqclka8pws78z-php-7.1.19-dev
checking for references to /build in /nix/store/9c89zh67va9w8manf44vqclka8pws78z-php-7.1.19-dev...
/nix/store/bqkri8ilhpgvsn6hrb95filhllrjgaqr-php-7.1.19
```
