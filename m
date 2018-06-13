From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add git sync
Date: Wed, 13 Jun 2018 03:50:25 +0000
Message-ID: <41876.c396805021@nixpkgs.nixlore.dev>
In-Reply-To: <41876@nixpkgs.nixlore.dev>
References: <41876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41876#issuecomment-396805021
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41876&attempt_id=f309e975-de78-4c2f-9e11-86fa3c8684f3)

Attempted: git-sync

Partial log (click to expand)
```
unpacking source archive /nix/store/mq5m03kfalv5my77934l8gqz1v0hc8zd-source
source root is source
patching sources
configuring
no configure script, doing nothing
installing
post-installation fixup
patching script interpreter paths in /nix/store/bzflg4s6myvqhvdxf2qwfh4i2nls4z7h-git-sync-20151024/bin
/nix/store/bzflg4s6myvqhvdxf2qwfh4i2nls4z7h-git-sync-20151024/bin/git-sync: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/bzflg4s6myvqhvdxf2qwfh4i2nls4z7h-git-sync-20151024
```
