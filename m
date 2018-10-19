From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: 2.5.2 -> 2.5.3
Date: Fri, 19 Oct 2018 02:02:31 +0000
Message-ID: <48693.c431221023@nixpkgs.nixlore.dev>
In-Reply-To: <48693@nixpkgs.nixlore.dev>
References: <48693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48693#issuecomment-431221023
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48693&attempt_id=a71476e6-dca7-4599-a0d2-d4b3325f0c30)

Attempted: ruby

Partial log (click to expand)
```
shrinking /nix/store/51sgjlq650kkxs7iz2wcz33lx74awn57-ruby-2.5.3/lib/ruby/2.5.0/aarch64-linux/zlib.so
shrinking /nix/store/51sgjlq650kkxs7iz2wcz33lx74awn57-ruby-2.5.3/lib/ruby/2.5.0/aarch64-linux/bigdecimal.so
shrinking /nix/store/51sgjlq650kkxs7iz2wcz33lx74awn57-ruby-2.5.3/lib/ruby/2.5.0/aarch64-linux/date_core.so
shrinking /nix/store/51sgjlq650kkxs7iz2wcz33lx74awn57-ruby-2.5.3/lib/ruby/2.5.0/aarch64-linux/ripper.so
gzipping man pages under /nix/store/51sgjlq650kkxs7iz2wcz33lx74awn57-ruby-2.5.3/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/51sgjlq650kkxs7iz2wcz33lx74awn57-ruby-2.5.3/lib  /nix/store/51sgjlq650kkxs7iz2wcz33lx74awn57-ruby-2.5.3/bin
patching script interpreter paths in /nix/store/51sgjlq650kkxs7iz2wcz33lx74awn57-ruby-2.5.3
checking for references to /build in /nix/store/51sgjlq650kkxs7iz2wcz33lx74awn57-ruby-2.5.3...
/nix/store/51sgjlq650kkxs7iz2wcz33lx74awn57-ruby-2.5.3
```
