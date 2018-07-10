From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Drop gnome3.gconf
Date: Tue, 10 Jul 2018 14:31:55 +0000
Message-ID: <43268.c403844115@nixpkgs.nixlore.dev>
In-Reply-To: <43268@nixpkgs.nixlore.dev>
References: <43268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43268#issuecomment-403844115
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43268&attempt_id=e49158f2-4a45-488b-90a3-74ac4c92b83d)

Attempted: gnome2.GConf

Partial log (click to expand)
```
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k65pq8mgq76mylsk44k2pv1mnd8dn2ka-gconf-3.2.6-dev/lib
patching script interpreter paths in /nix/store/k65pq8mgq76mylsk44k2pv1mnd8dn2ka-gconf-3.2.6-dev
checking for references to /build in /nix/store/k65pq8mgq76mylsk44k2pv1mnd8dn2ka-gconf-3.2.6-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/q4pn5zfrq03rxnibswsykz1jayswb52r-gconf-3.2.6-man
gzipping man pages under /nix/store/q4pn5zfrq03rxnibswsykz1jayswb52r-gconf-3.2.6-man/share/man/
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/q4pn5zfrq03rxnibswsykz1jayswb52r-gconf-3.2.6-man
checking for references to /build in /nix/store/q4pn5zfrq03rxnibswsykz1jayswb52r-gconf-3.2.6-man...
/nix/store/1ddlwklvqq3mw0wgsdq26cd8jxk6gl33-gconf-3.2.6
```
