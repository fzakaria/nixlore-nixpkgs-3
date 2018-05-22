From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atom: 1.27.0 -> 1.27.1, atom-beta: 1.24.0-beta3 -> 1.28.0-beta1
Date: Tue, 22 May 2018 00:26:53 +0000
Message-ID: <40886.c390825160@nixpkgs.nixlore.dev>
In-Reply-To: <40886@nixpkgs.nixlore.dev>
References: <40886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40886#issuecomment-390825160
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40886&attempt_id=fd7202d6-a676-4fa3-8261-c258f31ffd8b)

Attempted: atom-beta

Partial log (click to expand)
```
/nix/store/0s6jlnwphbr77gs99aizfw6n8nxb2c7d-atom-beta-1.28.0-beta1/share/atom-beta/resources/app/apm/node_modules/ajv/scripts/travis-gh-pages: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/0s6jlnwphbr77gs99aizfw6n8nxb2c7d-atom-beta-1.28.0-beta1/share/atom-beta/resources/app/apm/node_modules/ajv/scripts/prepare-tests: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/0s6jlnwphbr77gs99aizfw6n8nxb2c7d-atom-beta-1.28.0-beta1/share/atom-beta/resources/app/apm/node_modules/open/vendor/xdg-open: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/0s6jlnwphbr77gs99aizfw6n8nxb2c7d-atom-beta-1.28.0-beta1/share/atom-beta/resources/app/apm/script/postinstall.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/0s6jlnwphbr77gs99aizfw6n8nxb2c7d-atom-beta-1.28.0-beta1/share/atom-beta/resources/app/atom.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/0s6jlnwphbr77gs99aizfw6n8nxb2c7d-atom-beta-1.28.0-beta1...
cannot find section .dynamic
ln: failed to create symbolic link '/nix/store/0s6jlnwphbr77gs99aizfw6n8nxb2c7d-atom-beta-1.28.0-beta1/share/atom/resources/app.asar.unpacked/node_modules/dugite/git/bin/git': No such file or directory
builder for '/nix/store/wp8y4pv5g3hvl5ckmj6ngajmd6qdwwv5-atom-beta-1.28.0-beta1.drv' failed with exit code 1
error: build of '/nix/store/wp8y4pv5g3hvl5ckmj6ngajmd6qdwwv5-atom-beta-1.28.0-beta1.drv' failed
```
