From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.11.3 -> 1.11.4
Date: Sat, 27 Oct 2018 18:11:44 +0000
Message-ID: <49297.c433643095@nixpkgs.nixlore.dev>
In-Reply-To: <49297@nixpkgs.nixlore.dev>
References: <49297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49297#issuecomment-433643095
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49297&attempt_id=23264c8e-b3ec-44e0-a1eb-49a3acc3a054)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/lzql84asp597b5y1k6v5wglivk3wwddg-kubernetes-1.11.4-man
checking for references to /build in /nix/store/lzql84asp597b5y1k6v5wglivk3wwddg-kubernetes-1.11.4-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/5f2j34049r5lb4m8vy0v0gbakmnvgh3z-kubernetes-1.11.4-pause
shrinking /nix/store/5f2j34049r5lb4m8vy0v0gbakmnvgh3z-kubernetes-1.11.4-pause/bin/pause
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5f2j34049r5lb4m8vy0v0gbakmnvgh3z-kubernetes-1.11.4-pause/bin
patching script interpreter paths in /nix/store/5f2j34049r5lb4m8vy0v0gbakmnvgh3z-kubernetes-1.11.4-pause
checking for references to /build in /nix/store/5f2j34049r5lb4m8vy0v0gbakmnvgh3z-kubernetes-1.11.4-pause...
/nix/store/wfyrmzinimjmyqyim62wc85v2whjjyxq-kubernetes-1.11.4
```
