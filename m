From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skim: 0.3.2 -> 0.4.0
Date: Sun, 03 Jun 2018 16:01:03 +0000
Message-ID: <41417.c394172058@nixpkgs.nixlore.dev>
In-Reply-To: <41417@nixpkgs.nixlore.dev>
References: <41417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41417#issuecomment-394172058
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41417&attempt_id=b1c72fd4-e1a0-46f2-890c-315a350ae0a5)

Attempted: skim

Partial log (click to expand)
```
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9by1xrifz9paq5jqpdpjiwvjgk8hfjl8-skim-0.4.0/bin
patching script interpreter paths in /nix/store/9by1xrifz9paq5jqpdpjiwvjgk8hfjl8-skim-0.4.0
/nix/store/9by1xrifz9paq5jqpdpjiwvjgk8hfjl8-skim-0.4.0/bin/sk-tmux: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/9by1xrifz9paq5jqpdpjiwvjgk8hfjl8-skim-0.4.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/2f9q4vzcqmsbgg25aji1z9kvms98mmb0-skim-0.4.0-vim
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/2f9q4vzcqmsbgg25aji1z9kvms98mmb0-skim-0.4.0-vim
checking for references to /build in /nix/store/2f9q4vzcqmsbgg25aji1z9kvms98mmb0-skim-0.4.0-vim...
/nix/store/9by1xrifz9paq5jqpdpjiwvjgk8hfjl8-skim-0.4.0
```
