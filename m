From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: 0.0.20180625 -> 0.0.20180708
Date: Wed, 11 Jul 2018 08:33:17 +0000
Message-ID: <43318.c404089285@nixpkgs.nixlore.dev>
In-Reply-To: <43318@nixpkgs.nixlore.dev>
References: <43318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43318#issuecomment-404089285
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43318&attempt_id=28f6b582-696c-42a1-ba9c-5b2cd9e61ca9)

Attempted: wireguard-tools

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8haykmk5dkfbz3n63zrd22145140vzj0-wireguard-tools-0.0.20180708
shrinking /nix/store/8haykmk5dkfbz3n63zrd22145140vzj0-wireguard-tools-0.0.20180708/bin/wg
gzipping man pages under /nix/store/8haykmk5dkfbz3n63zrd22145140vzj0-wireguard-tools-0.0.20180708/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8haykmk5dkfbz3n63zrd22145140vzj0-wireguard-tools-0.0.20180708/lib  /nix/store/8haykmk5dkfbz3n63zrd22145140vzj0-wireguard-tools-0.0.20180708/bin
patching script interpreter paths in /nix/store/8haykmk5dkfbz3n63zrd22145140vzj0-wireguard-tools-0.0.20180708
/nix/store/8haykmk5dkfbz3n63zrd22145140vzj0-wireguard-tools-0.0.20180708/bin/wg-quick: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/8haykmk5dkfbz3n63zrd22145140vzj0-wireguard-tools-0.0.20180708...
/nix/store/8haykmk5dkfbz3n63zrd22145140vzj0-wireguard-tools-0.0.20180708
```
