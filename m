From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add git sync
Date: Tue, 26 Jun 2018 10:40:06 +0000
Message-ID: <41876.c400262754@nixpkgs.nixlore.dev>
In-Reply-To: <41876@nixpkgs.nixlore.dev>
References: <41876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41876#issuecomment-400262754
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41876&attempt_id=4a73bb12-7a6e-4f94-945d-4702dd4056dd)

Attempted: gitAndTools.git-sync

Partial log (click to expand)
```
source root is source
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
installing
post-installation fixup
patching script interpreter paths in /nix/store/5102bs0fk2m0knzshr3iacbk2kc3fyqn-git-sync-20151024/bin
/nix/store/5102bs0fk2m0knzshr3iacbk2kc3fyqn-git-sync-20151024/bin/git-sync: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/5102bs0fk2m0knzshr3iacbk2kc3fyqn-git-sync-20151024
```
