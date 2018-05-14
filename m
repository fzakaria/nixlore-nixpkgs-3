From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexus: fix setup and nixos test
Date: Mon, 14 May 2018 20:41:57 +0000
Message-ID: <40522.c388955825@nixpkgs.nixlore.dev>
In-Reply-To: <40522@nixpkgs.nixlore.dev>
References: <40522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40522#issuecomment-388955825
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40522&attempt_id=a28fad92-9c67-4389-a69b-2a5362eab6be)

Attempted: nexus

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qwq11zdliyv8azdmyr2gyk74qk0yspi5-nexus-3.11.0-01
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qwq11zdliyv8azdmyr2gyk74qk0yspi5-nexus-3.11.0-01/lib  /nix/store/qwq11zdliyv8azdmyr2gyk74qk0yspi5-nexus-3.11.0-01/bin
patching script interpreter paths in /nix/store/qwq11zdliyv8azdmyr2gyk74qk0yspi5-nexus-3.11.0-01
/nix/store/qwq11zdliyv8azdmyr2gyk74qk0yspi5-nexus-3.11.0-01/bin/nexus.orig: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/qwq11zdliyv8azdmyr2gyk74qk0yspi5-nexus-3.11.0-01/bin/.nexus-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/qwq11zdliyv8azdmyr2gyk74qk0yspi5-nexus-3.11.0-01...
warning: SQLite database '/nix/var/nix/db/db.sqlite' is busy
/nix/store/qwq11zdliyv8azdmyr2gyk74qk0yspi5-nexus-3.11.0-01
```
