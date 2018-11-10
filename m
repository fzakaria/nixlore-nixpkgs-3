From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.35 -> 2.4.37
Date: Sat, 10 Nov 2018 17:23:26 +0000
Message-ID: <50193.c437600429@nixpkgs.nixlore.dev>
In-Reply-To: <50193@nixpkgs.nixlore.dev>
References: <50193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50193#issuecomment-437600429
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50193&attempt_id=50d5ee4d-8f0a-4879-b18b-9c63279979bf)

Attempted: apacheHttpd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/2p17rkqk4f5x3and8d6rxnpj639mii7b-apache-httpd-2.4.37-man
gzipping man pages under /nix/store/2p17rkqk4f5x3and8d6rxnpj639mii7b-apache-httpd-2.4.37-man/share/man/
strip is /nix/store/426i2d272x6c8j4shwl1377xj2cf1ijj-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/2p17rkqk4f5x3and8d6rxnpj639mii7b-apache-httpd-2.4.37-man
checking for references to /build in /nix/store/2p17rkqk4f5x3and8d6rxnpj639mii7b-apache-httpd-2.4.37-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/mmv8jgayp2h2rc5azrxz00sk6vhnqj3y-apache-httpd-2.4.37-doc
strip is /nix/store/426i2d272x6c8j4shwl1377xj2cf1ijj-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/mmv8jgayp2h2rc5azrxz00sk6vhnqj3y-apache-httpd-2.4.37-doc
checking for references to /build in /nix/store/mmv8jgayp2h2rc5azrxz00sk6vhnqj3y-apache-httpd-2.4.37-doc...
/nix/store/sdh78h1gpk52hnjlscr68s22rmajja1h-apache-httpd-2.4.37
```
