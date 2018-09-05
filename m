From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.tracker: 2.1.3 -> 2.1.4
Date: Wed, 05 Sep 2018 08:41:36 +0000
Message-ID: <46086.c418648896@nixpkgs.nixlore.dev>
In-Reply-To: <46086@nixpkgs.nixlore.dev>
References: <46086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46086#issuecomment-418648896
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46086&attempt_id=6b5e38f7-90c2-49ee-9369-d6c7c3597d98)

Attempted: gnome3.tracker

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ahg0kfvc23l6nl7ana3h3a04qxf70yn0-tracker-2.1.4-dev
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ahg0kfvc23l6nl7ana3h3a04qxf70yn0-tracker-2.1.4-dev/lib
patching script interpreter paths in /nix/store/ahg0kfvc23l6nl7ana3h3a04qxf70yn0-tracker-2.1.4-dev
checking for references to /build in /nix/store/ahg0kfvc23l6nl7ana3h3a04qxf70yn0-tracker-2.1.4-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/6y819zkf3w78h9rizmdsi9pwyndqhgsr-tracker-2.1.4-devdoc
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/6y819zkf3w78h9rizmdsi9pwyndqhgsr-tracker-2.1.4-devdoc
checking for references to /build in /nix/store/6y819zkf3w78h9rizmdsi9pwyndqhgsr-tracker-2.1.4-devdoc...
/nix/store/38hyyaqjknca7gj2722vg2gqylv6xwcb-tracker-2.1.4
```
