From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquibase: 3.5.3 -> 3.5.5
Date: Tue, 27 Feb 2018 06:19:13 +0000
Message-ID: <35822.c368760164@nixpkgs.nixlore.dev>
In-Reply-To: <35822@nixpkgs.nixlore.dev>
References: <35822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35822#issuecomment-368760164
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35822&attempt_id=466508d7-eb92-4a9e-b1b5-7047a923f3f8)

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rz4v22fq3i2h46qclmjn0dx0vd5yq2vf-liquibase-3.5.5/lib  /nix/store/rz4v22fq3i2h46qclmjn0dx0vd5yq2vf-liquibase-3.5.5/bin
patching script interpreter paths in /nix/store/rz4v22fq3i2h46qclmjn0dx0vd5yq2vf-liquibase-3.5.5
/nix/store/rz4v22fq3i2h46qclmjn0dx0vd5yq2vf-liquibase-3.5.5/bin/liquibase: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/rz4v22fq3i2h46qclmjn0dx0vd5yq2vf-liquibase-3.5.5
```
