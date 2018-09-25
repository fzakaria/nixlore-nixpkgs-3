From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gildas: 20180801_a -> 20180901_a
Date: Tue, 25 Sep 2018 14:04:48 +0000
Message-ID: <46159.c424356631@nixpkgs.nixlore.dev>
In-Reply-To: <46159@nixpkgs.nixlore.dev>
References: <46159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46159#issuecomment-424356631
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46159&attempt_id=07192ed7-9075-4034-bd2f-fd6fabf954ec)

Attempted: gildas

Partial log (click to expand)
```
shrinking /nix/store/kx0ixcpbclb8wadqv4m9nw3xglyk0slb-gildas-20180901_a/libexec/lib/liblapack.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kx0ixcpbclb8wadqv4m9nw3xglyk0slb-gildas-20180901_a/libexec  /nix/store/kx0ixcpbclb8wadqv4m9nw3xglyk0slb-gildas-20180901_a/bin
patching script interpreter paths in /nix/store/kx0ixcpbclb8wadqv4m9nw3xglyk0slb-gildas-20180901_a
/nix/store/kx0ixcpbclb8wadqv4m9nw3xglyk0slb-gildas-20180901_a/libexec/bin/gag-format-f90.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/w48isnsy2535w5iry1xzw9rbsd5sxfsn-perl-5.28.0/bin/perl -w"
/nix/store/kx0ixcpbclb8wadqv4m9nw3xglyk0slb-gildas-20180901_a/libexec/bin/gag-get-interfaces.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/w48isnsy2535w5iry1xzw9rbsd5sxfsn-perl-5.28.0/bin/perl -w"
/nix/store/kx0ixcpbclb8wadqv4m9nw3xglyk0slb-gildas-20180901_a/libexec/bin/gag-parse-messages.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/w48isnsy2535w5iry1xzw9rbsd5sxfsn-perl-5.28.0/bin/perl -w"
/nix/store/kx0ixcpbclb8wadqv4m9nw3xglyk0slb-gildas-20180901_a/bin/gildas-wrapper.sh: interpreter directive changed from "/bin/sh -e" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh -e"
checking for references to /build in /nix/store/kx0ixcpbclb8wadqv4m9nw3xglyk0slb-gildas-20180901_a...
/nix/store/kx0ixcpbclb8wadqv4m9nw3xglyk0slb-gildas-20180901_a
```
