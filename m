From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexget: 2.14.18 -> 2.14.21
Date: Thu, 20 Sep 2018 20:58:55 +0000
Message-ID: <47053.c423331136@nixpkgs.nixlore.dev>
In-Reply-To: <47053@nixpkgs.nixlore.dev>
References: <47053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47053#issuecomment-423331136
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47053&attempt_id=be0445e3-54f3-49de-a36f-1e2b51305944)

Attempted: flexget

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/92l0y3q48nww2gnvv5zc7537i25q76qw-FlexGet-2.14.21
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/92l0y3q48nww2gnvv5zc7537i25q76qw-FlexGet-2.14.21/lib  /nix/store/92l0y3q48nww2gnvv5zc7537i25q76qw-FlexGet-2.14.21/bin
patching script interpreter paths in /nix/store/92l0y3q48nww2gnvv5zc7537i25q76qw-FlexGet-2.14.21
checking for references to /build in /nix/store/92l0y3q48nww2gnvv5zc7537i25q76qw-FlexGet-2.14.21...
wrapping `/nix/store/92l0y3q48nww2gnvv5zc7537i25q76qw-FlexGet-2.14.21/bin/flexget-headless'...
wrapping `/nix/store/92l0y3q48nww2gnvv5zc7537i25q76qw-FlexGet-2.14.21/bin/flexget'...
/nix/store/92l0y3q48nww2gnvv5zc7537i25q76qw-FlexGet-2.14.21
```
