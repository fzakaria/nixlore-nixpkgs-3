From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traefik: 1.7.1 -> 1.7.4
Date: Mon, 26 Nov 2018 18:08:45 +0000
Message-ID: <51067.c441739306@nixpkgs.nixlore.dev>
In-Reply-To: <51067@nixpkgs.nixlore.dev>
References: <51067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51067#issuecomment-441739306
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51067&attempt_id=84d84dea-e97a-451b-b53c-6fe2cbbf4630)

Attempted: traefik

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gacwaydy44y08h29p2b4vjnmmyxjx3lm-traefik-1.7.4-bin
shrinking /nix/store/gacwaydy44y08h29p2b4vjnmmyxjx3lm-traefik-1.7.4-bin/bin/traefik
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gacwaydy44y08h29p2b4vjnmmyxjx3lm-traefik-1.7.4-bin/bin
patching script interpreter paths in /nix/store/gacwaydy44y08h29p2b4vjnmmyxjx3lm-traefik-1.7.4-bin
checking for references to /build in /nix/store/gacwaydy44y08h29p2b4vjnmmyxjx3lm-traefik-1.7.4-bin...
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
/nix/store/gacwaydy44y08h29p2b4vjnmmyxjx3lm-traefik-1.7.4-bin
```
