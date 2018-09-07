From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.composer: 1.6.5 -> 1.7.2
Date: Fri, 07 Sep 2018 15:55:12 +0000
Message-ID: <46203.c419484329@nixpkgs.nixlore.dev>
In-Reply-To: <46203@nixpkgs.nixlore.dev>
References: <46203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46203#issuecomment-419484329
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46203&attempt_id=abec2706-a5bf-406a-9323-e485add50a14)

Attempted: php71Packages.composer, php72Packages.composer

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2vny0krcnl49az94j4c5kh1ss0h682h3-composer-1.7.2
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2vny0krcnl49az94j4c5kh1ss0h682h3-composer-1.7.2/libexec  /nix/store/2vny0krcnl49az94j4c5kh1ss0h682h3-composer-1.7.2/bin
patching script interpreter paths in /nix/store/2vny0krcnl49az94j4c5kh1ss0h682h3-composer-1.7.2
checking for references to /build in /nix/store/2vny0krcnl49az94j4c5kh1ss0h682h3-composer-1.7.2...
/nix/store/vsrdklad3gkip9825bvshmywi9fplvlg-composer-1.7.2
/nix/store/2vny0krcnl49az94j4c5kh1ss0h682h3-composer-1.7.2
```
