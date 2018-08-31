From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencolorio: use system lcms2 on aarch64
Date: Fri, 31 Aug 2018 06:12:32 +0000
Message-ID: <45682.c417562737@nixpkgs.nixlore.dev>
In-Reply-To: <45682@nixpkgs.nixlore.dev>
References: <45682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45682#issuecomment-417562737
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45682&attempt_id=dad7f19c-57bd-4872-b9c2-72cdd8b162ca)

Attempted: opencolorio

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/mj3mpn9aky3p7hw5a8gjbsc2mh5rjxs7-opencolorio-1.1.0/lib
patching script interpreter paths in /nix/store/mj3mpn9aky3p7hw5a8gjbsc2mh5rjxs7-opencolorio-1.1.0
/nix/store/mj3mpn9aky3p7hw5a8gjbsc2mh5rjxs7-opencolorio-1.1.0/share/ocio/setup_ocio.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/mj3mpn9aky3p7hw5a8gjbsc2mh5rjxs7-opencolorio-1.1.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/iz3hbqlz2dc3973jnw22pvlrxmv2n2qc-opencolorio-1.1.0-dev
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/iz3hbqlz2dc3973jnw22pvlrxmv2n2qc-opencolorio-1.1.0-dev/lib
patching script interpreter paths in /nix/store/iz3hbqlz2dc3973jnw22pvlrxmv2n2qc-opencolorio-1.1.0-dev
checking for references to /build in /nix/store/iz3hbqlz2dc3973jnw22pvlrxmv2n2qc-opencolorio-1.1.0-dev...
/nix/store/0nvhnhqhjdyz3sa8jypp5ip3vhfc6qbs-opencolorio-1.1.0-bin
```
