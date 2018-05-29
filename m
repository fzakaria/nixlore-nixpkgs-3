From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traefik: 1.5.2 -> 1.6.2
Date: Tue, 29 May 2018 13:31:06 +0000
Message-ID: <41208.c392777401@nixpkgs.nixlore.dev>
In-Reply-To: <41208@nixpkgs.nixlore.dev>
References: <41208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41208#issuecomment-392777401
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41208&attempt_id=2b7d2bea-a935-4d48-b573-3420e6f438af)

Attempted: traefik

Partial log (click to expand)
```
/nix/store/zr0mw2fvy6bpcsr9dyg4p96vn185wkfi-traefik-1.6.2/share/go/src/github.com/containous/traefik/script/test-unit: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
/nix/store/zr0mw2fvy6bpcsr9dyg4p96vn185wkfi-traefik-1.6.2/share/go/src/github.com/containous/traefik/script/update-cert.sh: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
/nix/store/zr0mw2fvy6bpcsr9dyg4p96vn185wkfi-traefik-1.6.2/share/go/src/github.com/containous/traefik/script/validate-errcheck: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
/nix/store/zr0mw2fvy6bpcsr9dyg4p96vn185wkfi-traefik-1.6.2/share/go/src/github.com/containous/traefik/script/validate-gofmt: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
/nix/store/zr0mw2fvy6bpcsr9dyg4p96vn185wkfi-traefik-1.6.2/share/go/src/github.com/containous/traefik/script/validate-golint: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
/nix/store/zr0mw2fvy6bpcsr9dyg4p96vn185wkfi-traefik-1.6.2/share/go/src/github.com/containous/traefik/script/validate-govet: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
/nix/store/zr0mw2fvy6bpcsr9dyg4p96vn185wkfi-traefik-1.6.2/share/go/src/github.com/containous/traefik/script/validate-misspell: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
/nix/store/zr0mw2fvy6bpcsr9dyg4p96vn185wkfi-traefik-1.6.2/share/go/src/github.com/containous/traefik/script/validate-vendor: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/zr0mw2fvy6bpcsr9dyg4p96vn185wkfi-traefik-1.6.2...
/nix/store/fkhkpr64fl4741nxld1ginfb4987a1n8-traefik-1.6.2-bin
```
