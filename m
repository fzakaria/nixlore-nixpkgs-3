From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.coqprime: init at 8.7.2 & 8.8
Date: Mon, 01 Oct 2018 10:53:58 +0000
Message-ID: <47589.c425866402@nixpkgs.nixlore.dev>
In-Reply-To: <47589@nixpkgs.nixlore.dev>
References: <47589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47589#issuecomment-425866402
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47589&attempt_id=2dbdc744-acd0-4a49-8d9f-ab3d9b637bdd)

Attempted: coqPackages.coqprime, coqPackages_8_7.coqprime

Partial log (click to expand)
```
make[1]: Entering directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/phwqjfiynlhg106ajpv7g6agbmv2w6lz-coq8.7-coqprime-8.7.2
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/phwqjfiynlhg106ajpv7g6agbmv2w6lz-coq8.7-coqprime-8.7.2/lib
patching script interpreter paths in /nix/store/phwqjfiynlhg106ajpv7g6agbmv2w6lz-coq8.7-coqprime-8.7.2
checking for references to /build in /nix/store/phwqjfiynlhg106ajpv7g6agbmv2w6lz-coq8.7-coqprime-8.7.2...
/nix/store/agdfxvx5cbw6ix648rrjfdsq53panki6-coq8.8-coqprime-8.8
/nix/store/phwqjfiynlhg106ajpv7g6agbmv2w6lz-coq8.7-coqprime-8.7.2
```
