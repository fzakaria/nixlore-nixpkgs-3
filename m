From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: 3.6.2 -> 3.6.3
Date: Thu, 09 Aug 2018 00:28:18 +0000
Message-ID: <44781.c411597539@nixpkgs.nixlore.dev>
In-Reply-To: <44781@nixpkgs.nixlore.dev>
References: <44781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44781#issuecomment-411597539
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44781&attempt_id=b14b8288-55a4-4222-b500-b08a31612324)

Attempted: geos

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p4fmdl58cz5nx21d9jq5n4ym54kc4y0j-geos-3.6.3
shrinking /nix/store/p4fmdl58cz5nx21d9jq5n4ym54kc4y0j-geos-3.6.3/lib/libgeos_c.so.1.10.3
shrinking /nix/store/p4fmdl58cz5nx21d9jq5n4ym54kc4y0j-geos-3.6.3/lib/libgeos-3.6.3.so
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p4fmdl58cz5nx21d9jq5n4ym54kc4y0j-geos-3.6.3/lib  /nix/store/p4fmdl58cz5nx21d9jq5n4ym54kc4y0j-geos-3.6.3/bin
patching script interpreter paths in /nix/store/p4fmdl58cz5nx21d9jq5n4ym54kc4y0j-geos-3.6.3
/nix/store/p4fmdl58cz5nx21d9jq5n4ym54kc4y0j-geos-3.6.3/bin/geos-config: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/p4fmdl58cz5nx21d9jq5n4ym54kc4y0j-geos-3.6.3...
/nix/store/p4fmdl58cz5nx21d9jq5n4ym54kc4y0j-geos-3.6.3
```
