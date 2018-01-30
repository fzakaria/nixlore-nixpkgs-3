From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-edge: 17.12.0 -> 18.01.0
Date: Tue, 30 Jan 2018 14:04:46 +0000
Message-ID: <33746.r92568577@nixpkgs.nixlore.dev>
In-Reply-To: <33746@nixpkgs.nixlore.dev>
References: <33746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33746#pullrequestreview-92568577
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.33746)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/bpb10ihylml1f28zqh7ggbyrwsacxp35-docker-18.01.0-ce
shrinking /nix/store/bpb10ihylml1f28zqh7ggbyrwsacxp35-docker-18.01.0-ce/libexec/docker/docker
shrinking /nix/store/bpb10ihylml1f28zqh7ggbyrwsacxp35-docker-18.01.0-ce/libexec/docker/dockerd
patching script interpreter paths in /nix/store/bpb10ihylml1f28zqh7ggbyrwsacxp35-docker-18.01.0-ce
checking for references to /tmp/nix-build-docker-18.01.0-ce.drv-0 in /nix/store/bpb10ihylml1f28zqh7ggbyrwsacxp35-docker-18.01.0-ce...
shrinking RPATHs of ELF executables and libraries in /nix/store/ii93zm92z29zr532mzdp202xjb5ky0r7-docker-18.01.0-ce-man
gzipping man pages under /nix/store/ii93zm92z29zr532mzdp202xjb5ky0r7-docker-18.01.0-ce-man/share/man/
patching script interpreter paths in /nix/store/ii93zm92z29zr532mzdp202xjb5ky0r7-docker-18.01.0-ce-man
checking for references to /tmp/nix-build-docker-18.01.0-ce.drv-0 in /nix/store/ii93zm92z29zr532mzdp202xjb5ky0r7-docker-18.01.0-ce-man...
/nix/store/bpb10ihylml1f28zqh7ggbyrwsacxp35-docker-18.01.0-ce
```
