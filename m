From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker_compose: 1.20.1 -> 1.21.2
Date: Sun, 24 Jun 2018 09:00:24 +0000
Message-ID: <42511.c399740774@nixpkgs.nixlore.dev>
In-Reply-To: <42511@nixpkgs.nixlore.dev>
References: <42511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42511#issuecomment-399740774
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42511&attempt_id=dc02cf2b-9007-4503-ae34-bc38cdeb0142)

Attempted: docker_compose

Partial log (click to expand)
```
Successfully installed docker-compose-1.21.2
/build/docker-compose-1.21.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z6xj749vplzm2x4hv93l34b41cb049kb-docker-compose-1.21.2
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z6xj749vplzm2x4hv93l34b41cb049kb-docker-compose-1.21.2/lib  /nix/store/z6xj749vplzm2x4hv93l34b41cb049kb-docker-compose-1.21.2/bin
patching script interpreter paths in /nix/store/z6xj749vplzm2x4hv93l34b41cb049kb-docker-compose-1.21.2
checking for references to /build in /nix/store/z6xj749vplzm2x4hv93l34b41cb049kb-docker-compose-1.21.2...
wrapping `/nix/store/z6xj749vplzm2x4hv93l34b41cb049kb-docker-compose-1.21.2/bin/docker-compose'...
/nix/store/z6xj749vplzm2x4hv93l34b41cb049kb-docker-compose-1.21.2
```
