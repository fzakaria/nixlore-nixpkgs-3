From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnumeric: 1.12.39 -> 1.12.43; goffice: 0.10.39 -> 0.10.43
Date: Wed, 05 Sep 2018 06:34:51 +0000
Message-ID: <46088.c418615440@nixpkgs.nixlore.dev>
In-Reply-To: <46088@nixpkgs.nixlore.dev>
References: <46088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46088#issuecomment-418615440
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46088&attempt_id=47147980-2da9-4e3c-b6a0-c4e1573b121d)

Attempted: gnumeric

Partial log (click to expand)
```
shrinking /nix/store/2ayv12vpbnngrihk5amc3xchmpzvqjv1-gnumeric-1.12.43/lib/gnumeric/1.12.43/plugins/lotus/lotus.so
shrinking /nix/store/2ayv12vpbnngrihk5amc3xchmpzvqjv1-gnumeric-1.12.43/lib/gnumeric/1.12.43/plugins/excel/excel.so
shrinking /nix/store/2ayv12vpbnngrihk5amc3xchmpzvqjv1-gnumeric-1.12.43/lib/libspreadsheet-1.12.43.so
gzipping man pages under /nix/store/2ayv12vpbnngrihk5amc3xchmpzvqjv1-gnumeric-1.12.43/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2ayv12vpbnngrihk5amc3xchmpzvqjv1-gnumeric-1.12.43/lib  /nix/store/2ayv12vpbnngrihk5amc3xchmpzvqjv1-gnumeric-1.12.43/bin
patching script interpreter paths in /nix/store/2ayv12vpbnngrihk5amc3xchmpzvqjv1-gnumeric-1.12.43
/nix/store/2ayv12vpbnngrihk5amc3xchmpzvqjv1-gnumeric-1.12.43/lib/gnumeric/1.12.43/plugins/perl-func/perl_func.pl: interpreter directive changed from "/usr/bin/perl" to "/nix/store/p3cg3qswdvq6vdjigs83did8km5dlqk7-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/2ayv12vpbnngrihk5amc3xchmpzvqjv1-gnumeric-1.12.43...
/nix/store/2ayv12vpbnngrihk5amc3xchmpzvqjv1-gnumeric-1.12.43
```
