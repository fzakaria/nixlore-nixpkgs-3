From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traefik: 1.6.5 -> 1.7.0
Date: Thu, 27 Sep 2018 17:22:54 +0000
Message-ID: <47431.c425174698@nixpkgs.nixlore.dev>
In-Reply-To: <47431@nixpkgs.nixlore.dev>
References: <47431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47431#issuecomment-425174698
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47431&attempt_id=7b508004-f269-40d2-8cd3-92dc4ad140bb)

Attempted: traefik

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xzdsqqdq5c993d34m00baxb28yz2v16h-traefik-1.7.0-bin
shrinking /nix/store/xzdsqqdq5c993d34m00baxb28yz2v16h-traefik-1.7.0-bin/bin/traefik
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xzdsqqdq5c993d34m00baxb28yz2v16h-traefik-1.7.0-bin/bin
patching script interpreter paths in /nix/store/xzdsqqdq5c993d34m00baxb28yz2v16h-traefik-1.7.0-bin
checking for references to /build in /nix/store/xzdsqqdq5c993d34m00baxb28yz2v16h-traefik-1.7.0-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/xzdsqqdq5c993d34m00baxb28yz2v16h-traefik-1.7.0-bin
```
