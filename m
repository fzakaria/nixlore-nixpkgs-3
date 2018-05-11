From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-iris: 3.17.5 -> 3.18.0
Date: Fri, 11 May 2018 11:19:10 +0000
Message-ID: <40336.c388335918@nixpkgs.nixlore.dev>
In-Reply-To: <40336@nixpkgs.nixlore.dev>
References: <40336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40336#issuecomment-388335918
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40336&attempt_id=b7f9abdc-812d-49aa-ab9a-1db2cdbe884c)

Attempted: mopidy-iris

Partial log (click to expand)
```
/build/Mopidy-Iris-3.18.0
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xn7j6hrh5xpi195mkrqg109qzrxlxddh-Mopidy-Iris-3.18.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xn7j6hrh5xpi195mkrqg109qzrxlxddh-Mopidy-Iris-3.18.0/lib
patching script interpreter paths in /nix/store/xn7j6hrh5xpi195mkrqg109qzrxlxddh-Mopidy-Iris-3.18.0
/nix/store/xn7j6hrh5xpi195mkrqg109qzrxlxddh-Mopidy-Iris-3.18.0/lib/python2.7/site-packages/mopidy_iris/system.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/xn7j6hrh5xpi195mkrqg109qzrxlxddh-Mopidy-Iris-3.18.0...
/nix/store/xn7j6hrh5xpi195mkrqg109qzrxlxddh-Mopidy-Iris-3.18.0
```
