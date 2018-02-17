From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune: 2017-04-12 -> 2018-02-15
Date: Sat, 17 Feb 2018 21:38:13 +0000
Message-ID: <35085.c366473357@nixpkgs.nixlore.dev>
In-Reply-To: <35085@nixpkgs.nixlore.dev>
References: <35085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35085#issuecomment-366473357
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35085&attempt_id=d1bb68e0-1524-4612-bd2a-1cd7ae138b3e)

Partial log (click to expand)
```
[ -e /nix/store/gmqzwdni9c12v075x2wsd2fi0acv8vwv-kakoune-unstable-2018-02-15/share/kak/autoload ] || ln -s rc /nix/store/gmqzwdni9c12v075x2wsd2fi0acv8vwv-kakoune-unstable-2018-02-15/share/kak/autoload
install -m 0644 ../colors/* /nix/store/gmqzwdni9c12v075x2wsd2fi0acv8vwv-kakoune-unstable-2018-02-15/share/kak/colors
install -m 0644 ../README.asciidoc /nix/store/gmqzwdni9c12v075x2wsd2fi0acv8vwv-kakoune-unstable-2018-02-15/share/doc/kak
install -m 0644 ../doc/kak.1.gz /nix/store/gmqzwdni9c12v075x2wsd2fi0acv8vwv-kakoune-unstable-2018-02-15/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/gmqzwdni9c12v075x2wsd2fi0acv8vwv-kakoune-unstable-2018-02-15/share/man/
strip is /nix/store/v8ifq0hapblpr2z0hx4wvwg02w4aczqy-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/gmqzwdni9c12v075x2wsd2fi0acv8vwv-kakoune-unstable-2018-02-15/bin
patching script interpreter paths in /nix/store/gmqzwdni9c12v075x2wsd2fi0acv8vwv-kakoune-unstable-2018-02-15
/nix/store/gmqzwdni9c12v075x2wsd2fi0acv8vwv-kakoune-unstable-2018-02-15
```
