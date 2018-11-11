From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-compose: rename from docker_compose, python3 by default
Date: Sun, 11 Nov 2018 11:32:07 +0000
Message-ID: <50176.c437662556@nixpkgs.nixlore.dev>
In-Reply-To: <50176@nixpkgs.nixlore.dev>
References: <50176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50176#issuecomment-437662556
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50176&attempt_id=fa0c2238-e473-4aa7-bf34-8ee4ee3b4ada)

Attempted: docker-compose

Partial log (click to expand)
```
Successfully installed docker-compose-1.23.1
/build/docker-compose-1.23.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vc5b00fzi5xhj3r4xrsxwjajcvafww3x-docker-compose-1.23.1
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vc5b00fzi5xhj3r4xrsxwjajcvafww3x-docker-compose-1.23.1/lib  /nix/store/vc5b00fzi5xhj3r4xrsxwjajcvafww3x-docker-compose-1.23.1/bin
patching script interpreter paths in /nix/store/vc5b00fzi5xhj3r4xrsxwjajcvafww3x-docker-compose-1.23.1
checking for references to /build in /nix/store/vc5b00fzi5xhj3r4xrsxwjajcvafww3x-docker-compose-1.23.1...
wrapping `/nix/store/vc5b00fzi5xhj3r4xrsxwjajcvafww3x-docker-compose-1.23.1/bin/docker-compose'...
/nix/store/vc5b00fzi5xhj3r4xrsxwjajcvafww3x-docker-compose-1.23.1
```
