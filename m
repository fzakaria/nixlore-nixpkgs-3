From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] procps-ng: 3.3.13 -> 3.3.14, fix source hash issue
Date: Thu, 19 Apr 2018 20:35:12 +0000
Message-ID: <39167.c382872299@nixpkgs.nixlore.dev>
In-Reply-To: <39167@nixpkgs.nixlore.dev>
References: <39167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39167#issuecomment-382872299
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39167&attempt_id=561c44be-324e-478f-990b-1b68da782d52)

Attempted: procps-ng

Partial log (click to expand)
```
shrinking /nix/store/pg5abrxxjb91n35qgwmx0ip2wjqbgwii-procps-3.3.14/bin/free
shrinking /nix/store/pg5abrxxjb91n35qgwmx0ip2wjqbgwii-procps-3.3.14/bin/ps
shrinking /nix/store/pg5abrxxjb91n35qgwmx0ip2wjqbgwii-procps-3.3.14/lib/libprocps.so.6.1.0
gzipping man pages under /nix/store/pg5abrxxjb91n35qgwmx0ip2wjqbgwii-procps-3.3.14/share/man/
strip is /nix/store/g6ppn3cjscxg0jw5wcnc7413wwx1fn77-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pg5abrxxjb91n35qgwmx0ip2wjqbgwii-procps-3.3.14/lib  /nix/store/pg5abrxxjb91n35qgwmx0ip2wjqbgwii-procps-3.3.14/bin  /nix/store/pg5abrxxjb91n35qgwmx0ip2wjqbgwii-procps-3.3.14/sbin
patching script interpreter paths in /nix/store/pg5abrxxjb91n35qgwmx0ip2wjqbgwii-procps-3.3.14
checking for references to /build in /nix/store/pg5abrxxjb91n35qgwmx0ip2wjqbgwii-procps-3.3.14...
moving /nix/store/pg5abrxxjb91n35qgwmx0ip2wjqbgwii-procps-3.3.14/sbin/* to /nix/store/pg5abrxxjb91n35qgwmx0ip2wjqbgwii-procps-3.3.14/bin
/nix/store/pg5abrxxjb91n35qgwmx0ip2wjqbgwii-procps-3.3.14
```
