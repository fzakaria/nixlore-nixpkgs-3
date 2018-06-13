From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add git sync
Date: Wed, 13 Jun 2018 03:49:38 +0000
Message-ID: <41876.c396804917@nixpkgs.nixlore.dev>
In-Reply-To: <41876@nixpkgs.nixlore.dev>
References: <41876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41876#issuecomment-396804917
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41876&attempt_id=02ce3ed8-e8b6-4915-8ef4-01b12c12a28f)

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
patching script interpreter paths in /nix/store/ywasxkp7jg4yxnai6kwdks7w3jx6l9yz-git-sync-20151024/bin
/nix/store/ywasxkp7jg4yxnai6kwdks7w3jx6l9yz-git-sync-20151024/bin/git-sync: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/ywasxkp7jg4yxnai6kwdks7w3jx6l9yz-git-sync-20151024
```
