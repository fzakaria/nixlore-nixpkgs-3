From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-reparent: init at 2018-11-27
Date: Wed, 28 Nov 2018 02:54:56 +0000
Message-ID: <51157.c442300313@nixpkgs.nixlore.dev>
In-Reply-To: <51157@nixpkgs.nixlore.dev>
References: <51157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51157#issuecomment-442300313
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51157&attempt_id=eb1300d2-bfdf-47db-90e8-518e53d848fd)

Attempted: gitAndTools.git-reparent

Partial log (click to expand)
```
no configure script, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1dcq5hhi6wcy9v3d8kj7kzlh41baz02h-git-reparent-2017-09-03
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1dcq5hhi6wcy9v3d8kj7kzlh41baz02h-git-reparent-2017-09-03/bin
patching script interpreter paths in /nix/store/1dcq5hhi6wcy9v3d8kj7kzlh41baz02h-git-reparent-2017-09-03
/nix/store/1dcq5hhi6wcy9v3d8kj7kzlh41baz02h-git-reparent-2017-09-03/bin/git-reparent: interpreter directive changed from "/bin/sh" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/1dcq5hhi6wcy9v3d8kj7kzlh41baz02h-git-reparent-2017-09-03...
/nix/store/1dcq5hhi6wcy9v3d8kj7kzlh41baz02h-git-reparent-2017-09-03
```
