From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-iris: 3.26.1 -> 3.26.2
Date: Sat, 22 Sep 2018 17:17:26 +0000
Message-ID: <47161.c423759363@nixpkgs.nixlore.dev>
In-Reply-To: <47161@nixpkgs.nixlore.dev>
References: <47161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47161#issuecomment-423759363
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47161&attempt_id=fb2e19a6-2569-4fcb-b8b8-cec84571c0d6)

Attempted: mopidy-iris

Partial log (click to expand)
```
/build/Mopidy-Iris-3.26.2
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x44ghfjnax61b8z2110bivxd4cm6z6r7-Mopidy-Iris-3.26.2
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x44ghfjnax61b8z2110bivxd4cm6z6r7-Mopidy-Iris-3.26.2/lib
patching script interpreter paths in /nix/store/x44ghfjnax61b8z2110bivxd4cm6z6r7-Mopidy-Iris-3.26.2
/nix/store/x44ghfjnax61b8z2110bivxd4cm6z6r7-Mopidy-Iris-3.26.2/lib/python2.7/site-packages/mopidy_iris/system.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/x44ghfjnax61b8z2110bivxd4cm6z6r7-Mopidy-Iris-3.26.2...
/nix/store/x44ghfjnax61b8z2110bivxd4cm6z6r7-Mopidy-Iris-3.26.2
```
