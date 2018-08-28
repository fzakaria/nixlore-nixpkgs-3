From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-iris: 3.24.0 -> 3.25.1
Date: Tue, 28 Aug 2018 08:06:07 +0000
Message-ID: <45695.c416490270@nixpkgs.nixlore.dev>
In-Reply-To: <45695@nixpkgs.nixlore.dev>
References: <45695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45695#issuecomment-416490270
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45695&attempt_id=2fc873d1-20d0-4cc8-8c85-b4f6dde86071)

Attempted: mopidy-iris

Partial log (click to expand)
```
/build/Mopidy-Iris-3.25.1
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m8dys2rf5bgil06pw208hnwc54cry40h-Mopidy-Iris-3.25.1
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m8dys2rf5bgil06pw208hnwc54cry40h-Mopidy-Iris-3.25.1/lib
patching script interpreter paths in /nix/store/m8dys2rf5bgil06pw208hnwc54cry40h-Mopidy-Iris-3.25.1
/nix/store/m8dys2rf5bgil06pw208hnwc54cry40h-Mopidy-Iris-3.25.1/lib/python2.7/site-packages/mopidy_iris/system.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/m8dys2rf5bgil06pw208hnwc54cry40h-Mopidy-Iris-3.25.1...
/nix/store/m8dys2rf5bgil06pw208hnwc54cry40h-Mopidy-Iris-3.25.1
```
