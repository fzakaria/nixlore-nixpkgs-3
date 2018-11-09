From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.12.1 -> 1.12.2
Date: Fri, 09 Nov 2018 21:50:37 +0000
Message-ID: <50071.c437506026@nixpkgs.nixlore.dev>
In-Reply-To: <50071@nixpkgs.nixlore.dev>
References: <50071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50071#issuecomment-437506026
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50071&attempt_id=d6ea73fc-e44e-4a8a-877b-a234830b2f72)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/86asspsmldc6mq7gz67z1yk8paw0kk6j-kubernetes-1.12.2-man
checking for references to /build in /nix/store/86asspsmldc6mq7gz67z1yk8paw0kk6j-kubernetes-1.12.2-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/xkchgiyb9p8gdnvrxi6qfnjji3a2d60m-kubernetes-1.12.2-pause
shrinking /nix/store/xkchgiyb9p8gdnvrxi6qfnjji3a2d60m-kubernetes-1.12.2-pause/bin/pause
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xkchgiyb9p8gdnvrxi6qfnjji3a2d60m-kubernetes-1.12.2-pause/bin
patching script interpreter paths in /nix/store/xkchgiyb9p8gdnvrxi6qfnjji3a2d60m-kubernetes-1.12.2-pause
checking for references to /build in /nix/store/xkchgiyb9p8gdnvrxi6qfnjji3a2d60m-kubernetes-1.12.2-pause...
/nix/store/wji6x65448vi1b2qwcs6p1sypylllhqm-kubernetes-1.12.2
```
