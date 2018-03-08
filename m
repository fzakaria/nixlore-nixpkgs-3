From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-radar: 0.5 -> 0.6
Date: Thu, 08 Mar 2018 17:04:21 +0000
Message-ID: <36539.c371552918@nixpkgs.nixlore.dev>
In-Reply-To: <36539@nixpkgs.nixlore.dev>
References: <36539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36539#issuecomment-371552918
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36539&attempt_id=7f6ef736-878c-49a3-8ab1-9357a69f54fc)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p0qnglv34aidwl7ivz2ykdwbxm9fvz2c-git-radar-0.6
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/p0qnglv34aidwl7ivz2ykdwbxm9fvz2c-git-radar-0.6/bin
patching script interpreter paths in /nix/store/p0qnglv34aidwl7ivz2ykdwbxm9fvz2c-git-radar-0.6
/nix/store/p0qnglv34aidwl7ivz2ykdwbxm9fvz2c-git-radar-0.6/prompt.bash: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/p0qnglv34aidwl7ivz2ykdwbxm9fvz2c-git-radar-0.6/fetch.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/p0qnglv34aidwl7ivz2ykdwbxm9fvz2c-git-radar-0.6/git-radar: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/p0qnglv34aidwl7ivz2ykdwbxm9fvz2c-git-radar-0.6...
/nix/store/p0qnglv34aidwl7ivz2ykdwbxm9fvz2c-git-radar-0.6
```
