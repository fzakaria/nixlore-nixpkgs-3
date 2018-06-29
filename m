From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openafs_1_8: Init at 1.8.0 (was: openafs: 1.6.22.3 -> 1.8.0)
Date: Fri, 29 Jun 2018 22:29:23 +0000
Message-ID: <41889.c401489528@nixpkgs.nixlore.dev>
In-Reply-To: <41889@nixpkgs.nixlore.dev>
References: <41889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41889#issuecomment-401489528
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41889&attempt_id=a6c72407-17de-48dc-bb25-580ad0663503)

Attempted: openafs_1_8

Partial log (click to expand)
```
shrinking /nix/store/4lczh0rw68wh8f8ipj30y96ar2zc88yw-openafs-1.8.0-server/libexec/openafs/dasalvager
shrinking /nix/store/4lczh0rw68wh8f8ipj30y96ar2zc88yw-openafs-1.8.0-server/libexec/openafs/salvageserver
shrinking /nix/store/4lczh0rw68wh8f8ipj30y96ar2zc88yw-openafs-1.8.0-server/libexec/openafs/dafileserver
shrinking /nix/store/4lczh0rw68wh8f8ipj30y96ar2zc88yw-openafs-1.8.0-server/libexec/openafs/davolserver
shrinking /nix/store/4lczh0rw68wh8f8ipj30y96ar2zc88yw-openafs-1.8.0-server/libexec/openafs/upserver
shrinking /nix/store/4lczh0rw68wh8f8ipj30y96ar2zc88yw-openafs-1.8.0-server/libexec/openafs/upclient
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4lczh0rw68wh8f8ipj30y96ar2zc88yw-openafs-1.8.0-server/libexec
patching script interpreter paths in /nix/store/4lczh0rw68wh8f8ipj30y96ar2zc88yw-openafs-1.8.0-server
checking for references to /build in /nix/store/4lczh0rw68wh8f8ipj30y96ar2zc88yw-openafs-1.8.0-server...
```
