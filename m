From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker_compose: 1.20.1 -> 1.21.2
Date: Sun, 24 Jun 2018 09:00:22 +0000
Message-ID: <42511.c399740771@nixpkgs.nixlore.dev>
In-Reply-To: <42511@nixpkgs.nixlore.dev>
References: <42511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42511#issuecomment-399740771
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42511&attempt_id=e66ccc62-6356-4591-8620-133a2ac50ccb)

Attempted: docker_compose

Partial log (click to expand)
```
Successfully installed docker-compose-1.21.2
/build/docker-compose-1.21.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mzgzzl9z9x9sajc7ya0ak0i3n8wvr228-docker-compose-1.21.2
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mzgzzl9z9x9sajc7ya0ak0i3n8wvr228-docker-compose-1.21.2/lib  /nix/store/mzgzzl9z9x9sajc7ya0ak0i3n8wvr228-docker-compose-1.21.2/bin
patching script interpreter paths in /nix/store/mzgzzl9z9x9sajc7ya0ak0i3n8wvr228-docker-compose-1.21.2
checking for references to /build in /nix/store/mzgzzl9z9x9sajc7ya0ak0i3n8wvr228-docker-compose-1.21.2...
wrapping `/nix/store/mzgzzl9z9x9sajc7ya0ak0i3n8wvr228-docker-compose-1.21.2/bin/docker-compose'...
/nix/store/mzgzzl9z9x9sajc7ya0ak0i3n8wvr228-docker-compose-1.21.2
```
