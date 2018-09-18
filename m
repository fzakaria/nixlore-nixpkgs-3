From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.pre-commit: 1.10.4 -> 1.11.0
Date: Tue, 18 Sep 2018 11:46:13 +0000
Message-ID: <46824.c422361236@nixpkgs.nixlore.dev>
In-Reply-To: <46824@nixpkgs.nixlore.dev>
References: <46824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46824#issuecomment-422361236
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46824&attempt_id=e8c1dd10-c75a-4b44-b905-af31e2354076)

Attempted: gitAndTools.pre-commit

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/94hrrm5pwcdcw5bvnk7lk4vrm7a3mgdf-pre_commit-1.11.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/94hrrm5pwcdcw5bvnk7lk4vrm7a3mgdf-pre_commit-1.11.0/lib  /nix/store/94hrrm5pwcdcw5bvnk7lk4vrm7a3mgdf-pre_commit-1.11.0/bin
patching script interpreter paths in /nix/store/94hrrm5pwcdcw5bvnk7lk4vrm7a3mgdf-pre_commit-1.11.0
/nix/store/94hrrm5pwcdcw5bvnk7lk4vrm7a3mgdf-pre_commit-1.11.0/lib/python3.6/site-packages/pre_commit/resources/hook-tmpl: interpreter directive changed from "/usr/bin/env python" to "/nix/store/sb88r9crdhinhkm6vpxwzf5zmij86p8v-python3-3.6.6/bin/python"
checking for references to /build in /nix/store/94hrrm5pwcdcw5bvnk7lk4vrm7a3mgdf-pre_commit-1.11.0...
wrapping `/nix/store/94hrrm5pwcdcw5bvnk7lk4vrm7a3mgdf-pre_commit-1.11.0/bin/pre-commit-validate-manifest'...
wrapping `/nix/store/94hrrm5pwcdcw5bvnk7lk4vrm7a3mgdf-pre_commit-1.11.0/bin/pre-commit-validate-config'...
wrapping `/nix/store/94hrrm5pwcdcw5bvnk7lk4vrm7a3mgdf-pre_commit-1.11.0/bin/pre-commit'...
/nix/store/94hrrm5pwcdcw5bvnk7lk4vrm7a3mgdf-pre_commit-1.11.0
```
