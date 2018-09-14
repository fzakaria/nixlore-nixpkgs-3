From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lollypop: wrap search provider
Date: Fri, 14 Sep 2018 00:25:00 +0000
Message-ID: <46559.c421192580@nixpkgs.nixlore.dev>
In-Reply-To: <46559@nixpkgs.nixlore.dev>
References: <46559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46559#issuecomment-421192580
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46559&attempt_id=cc16a5e5-55f8-45e4-93f4-55bfb1acf302)

Attempted: lollypop

Partial log (click to expand)
```
Wrapping program /nix/store/nymqspqazmdkjvg8mka21gc6x8bckzs8-lollypop-0.9.522/bin/lollypop
Wrapping program /nix/store/nymqspqazmdkjvg8mka21gc6x8bckzs8-lollypop-0.9.522/libexec/lollypop-sp
shrinking RPATHs of ELF executables and libraries in /nix/store/nymqspqazmdkjvg8mka21gc6x8bckzs8-lollypop-0.9.522
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nymqspqazmdkjvg8mka21gc6x8bckzs8-lollypop-0.9.522/lib  /nix/store/nymqspqazmdkjvg8mka21gc6x8bckzs8-lollypop-0.9.522/libexec  /nix/store/nymqspqazmdkjvg8mka21gc6x8bckzs8-lollypop-0.9.522/bin
patching script interpreter paths in /nix/store/nymqspqazmdkjvg8mka21gc6x8bckzs8-lollypop-0.9.522
checking for references to /build in /nix/store/nymqspqazmdkjvg8mka21gc6x8bckzs8-lollypop-0.9.522...
wrapping `/nix/store/nymqspqazmdkjvg8mka21gc6x8bckzs8-lollypop-0.9.522/bin/.lollypop-wrapped'...
wrapping `/nix/store/nymqspqazmdkjvg8mka21gc6x8bckzs8-lollypop-0.9.522/bin/.lollypop-cli-wrapped'...
/nix/store/nymqspqazmdkjvg8mka21gc6x8bckzs8-lollypop-0.9.522
```
