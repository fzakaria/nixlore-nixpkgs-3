From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker_compose: 1.22.0 -> 1.23.1
Date: Sat, 10 Nov 2018 06:56:04 +0000
Message-ID: <50134.c437563474@nixpkgs.nixlore.dev>
In-Reply-To: <50134@nixpkgs.nixlore.dev>
References: <50134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50134#issuecomment-437563474
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50134&attempt_id=a1feacde-e710-4345-91e1-9214aaf3d970)

Attempted: docker_compose

Partial log (click to expand)
```
Successfully installed docker-compose-1.23.1
/build/docker-compose-1.23.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/86h2lzpykr4rb82arzcknh6l84b16l5y-docker-compose-1.23.1
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/86h2lzpykr4rb82arzcknh6l84b16l5y-docker-compose-1.23.1/lib  /nix/store/86h2lzpykr4rb82arzcknh6l84b16l5y-docker-compose-1.23.1/bin
patching script interpreter paths in /nix/store/86h2lzpykr4rb82arzcknh6l84b16l5y-docker-compose-1.23.1
checking for references to /build in /nix/store/86h2lzpykr4rb82arzcknh6l84b16l5y-docker-compose-1.23.1...
wrapping `/nix/store/86h2lzpykr4rb82arzcknh6l84b16l5y-docker-compose-1.23.1/bin/docker-compose'...
/nix/store/86h2lzpykr4rb82arzcknh6l84b16l5y-docker-compose-1.23.1
```
