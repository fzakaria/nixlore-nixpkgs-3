From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php71: 7.1.21 -> 7.1.22
Date: Sat, 15 Sep 2018 12:57:30 +0000
Message-ID: <46697.c421566524@nixpkgs.nixlore.dev>
In-Reply-To: <46697@nixpkgs.nixlore.dev>
References: <46697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46697#issuecomment-421566524
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46697&attempt_id=320cfca4-2f5e-4832-bffa-094da2e40565)

Attempted: php71

Partial log (click to expand)
```
/nix/store/fsy37l7pf4n8cpxdxz3bwgqmcb5m9j8s-php-7.1.22/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/fsy37l7pf4n8cpxdxz3bwgqmcb5m9j8s-php-7.1.22/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/fsy37l7pf4n8cpxdxz3bwgqmcb5m9j8s-php-7.1.22/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/fsy37l7pf4n8cpxdxz3bwgqmcb5m9j8s-php-7.1.22...
moving /nix/store/fsy37l7pf4n8cpxdxz3bwgqmcb5m9j8s-php-7.1.22/sbin/* to /nix/store/fsy37l7pf4n8cpxdxz3bwgqmcb5m9j8s-php-7.1.22/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/91wik8hb8hnib6f0y6ygkhmny5gday3z-php-7.1.22-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/91wik8hb8hnib6f0y6ygkhmny5gday3z-php-7.1.22-dev
checking for references to /build in /nix/store/91wik8hb8hnib6f0y6ygkhmny5gday3z-php-7.1.22-dev...
/nix/store/fsy37l7pf4n8cpxdxz3bwgqmcb5m9j8s-php-7.1.22
```
