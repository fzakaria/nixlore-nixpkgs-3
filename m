From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-iris: 3.28.1 -> 3.29.2
Date: Fri, 09 Nov 2018 17:13:44 +0000
Message-ID: <50035.c437428750@nixpkgs.nixlore.dev>
In-Reply-To: <50035@nixpkgs.nixlore.dev>
References: <50035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50035#issuecomment-437428750
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50035&attempt_id=5796be46-7c25-496b-b16a-e88ce10dcec2)

Attempted: mopidy-iris

Partial log (click to expand)
```
/build/Mopidy-Iris-3.29.2
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2cbflxyig0j6p6lky9mg35wmzv1mf5gi-Mopidy-Iris-3.29.2
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2cbflxyig0j6p6lky9mg35wmzv1mf5gi-Mopidy-Iris-3.29.2/lib
patching script interpreter paths in /nix/store/2cbflxyig0j6p6lky9mg35wmzv1mf5gi-Mopidy-Iris-3.29.2
/nix/store/2cbflxyig0j6p6lky9mg35wmzv1mf5gi-Mopidy-Iris-3.29.2/lib/python2.7/site-packages/mopidy_iris/system.sh: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/2cbflxyig0j6p6lky9mg35wmzv1mf5gi-Mopidy-Iris-3.29.2...
/nix/store/2cbflxyig0j6p6lky9mg35wmzv1mf5gi-Mopidy-Iris-3.29.2
```
