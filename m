From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helm: build from source
Date: Wed, 10 Oct 2018 10:42:53 +0000
Message-ID: <48092.c428525762@nixpkgs.nixlore.dev>
In-Reply-To: <48092@nixpkgs.nixlore.dev>
References: <48092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48092#issuecomment-428525762
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48092&attempt_id=68f2fca7-8fff-4cc1-919c-7e8c86f42049)

Attempted: kubernetes-helm

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/k0ymmdsj3jlnlh6rry64q2ixclq6cxi7-helm-2.11.0-bin
shrinking /nix/store/k0ymmdsj3jlnlh6rry64q2ixclq6cxi7-helm-2.11.0-bin/bin/rudder
shrinking /nix/store/k0ymmdsj3jlnlh6rry64q2ixclq6cxi7-helm-2.11.0-bin/bin/helm
shrinking /nix/store/k0ymmdsj3jlnlh6rry64q2ixclq6cxi7-helm-2.11.0-bin/bin/tiller
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k0ymmdsj3jlnlh6rry64q2ixclq6cxi7-helm-2.11.0-bin/bin
patching script interpreter paths in /nix/store/k0ymmdsj3jlnlh6rry64q2ixclq6cxi7-helm-2.11.0-bin
checking for references to /build in /nix/store/k0ymmdsj3jlnlh6rry64q2ixclq6cxi7-helm-2.11.0-bin...
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
/nix/store/k0ymmdsj3jlnlh6rry64q2ixclq6cxi7-helm-2.11.0-bin
```
