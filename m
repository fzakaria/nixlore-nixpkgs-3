From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traefik: 1.7.1 -> 1.7.4
Date: Mon, 26 Nov 2018 18:01:56 +0000
Message-ID: <51067.c441736952@nixpkgs.nixlore.dev>
In-Reply-To: <51067@nixpkgs.nixlore.dev>
References: <51067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51067#issuecomment-441736952
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51067&attempt_id=d2713100-3cf0-49a5-879e-3db42bae6a7c)

Attempted: traefik

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lfrck6wxlafdg4da1whcd1bpa8mmyrmc-traefik-1.7.4-bin
shrinking /nix/store/lfrck6wxlafdg4da1whcd1bpa8mmyrmc-traefik-1.7.4-bin/bin/traefik
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lfrck6wxlafdg4da1whcd1bpa8mmyrmc-traefik-1.7.4-bin/bin
patching script interpreter paths in /nix/store/lfrck6wxlafdg4da1whcd1bpa8mmyrmc-traefik-1.7.4-bin
checking for references to /build in /nix/store/lfrck6wxlafdg4da1whcd1bpa8mmyrmc-traefik-1.7.4-bin...
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
/nix/store/lfrck6wxlafdg4da1whcd1bpa8mmyrmc-traefik-1.7.4-bin
```
