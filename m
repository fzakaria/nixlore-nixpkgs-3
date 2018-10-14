From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-iris: 3.26.2 -> 3.27.1
Date: Sun, 14 Oct 2018 11:59:18 +0000
Message-ID: <48393.c429620515@nixpkgs.nixlore.dev>
In-Reply-To: <48393@nixpkgs.nixlore.dev>
References: <48393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48393#issuecomment-429620515
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48393&attempt_id=305ebe73-db96-4057-9b15-c880414e480c)

Attempted: mopidy-iris

Partial log (click to expand)
```
/build/Mopidy-Iris-3.27.1
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g6a9f44vypwibp56zj9bq0ikhj2my54p-Mopidy-Iris-3.27.1
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g6a9f44vypwibp56zj9bq0ikhj2my54p-Mopidy-Iris-3.27.1/lib
patching script interpreter paths in /nix/store/g6a9f44vypwibp56zj9bq0ikhj2my54p-Mopidy-Iris-3.27.1
/nix/store/g6a9f44vypwibp56zj9bq0ikhj2my54p-Mopidy-Iris-3.27.1/lib/python2.7/site-packages/mopidy_iris/system.sh: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/g6a9f44vypwibp56zj9bq0ikhj2my54p-Mopidy-Iris-3.27.1...
/nix/store/g6a9f44vypwibp56zj9bq0ikhj2my54p-Mopidy-Iris-3.27.1
```
