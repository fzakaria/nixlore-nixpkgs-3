From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-iris: 3.29.2 -> 3.30.0
Date: Mon, 19 Nov 2018 08:39:15 +0000
Message-ID: <50686.c439812197@nixpkgs.nixlore.dev>
In-Reply-To: <50686@nixpkgs.nixlore.dev>
References: <50686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50686#issuecomment-439812197
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50686&attempt_id=3cb7f891-64ff-4569-8490-9d73678c2d77)

Attempted: mopidy-iris

Partial log (click to expand)
```
/build/Mopidy-Iris-3.30.0
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mx4mlvdz2lzk494g6xzh7y8pvzd3npmx-Mopidy-Iris-3.30.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mx4mlvdz2lzk494g6xzh7y8pvzd3npmx-Mopidy-Iris-3.30.0/lib
patching script interpreter paths in /nix/store/mx4mlvdz2lzk494g6xzh7y8pvzd3npmx-Mopidy-Iris-3.30.0
/nix/store/mx4mlvdz2lzk494g6xzh7y8pvzd3npmx-Mopidy-Iris-3.30.0/lib/python2.7/site-packages/mopidy_iris/system.sh: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/mx4mlvdz2lzk494g6xzh7y8pvzd3npmx-Mopidy-Iris-3.30.0...
/nix/store/mx4mlvdz2lzk494g6xzh7y8pvzd3npmx-Mopidy-Iris-3.30.0
```
