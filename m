From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-iris: 3.31.1 -> 3.31.2
Date: Tue, 27 Nov 2018 21:18:21 +0000
Message-ID: <51074.c442220562@nixpkgs.nixlore.dev>
In-Reply-To: <51074@nixpkgs.nixlore.dev>
References: <51074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51074#issuecomment-442220562
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51074&attempt_id=10018f6c-c793-467b-8bbf-4e5ec13559c8)

Attempted: mopidy-iris

Partial log (click to expand)
```
/build/Mopidy-Iris-3.31.2
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/24b4f3gby6bfjiyl6ilxhifqzmwflz7d-Mopidy-Iris-3.31.2
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/24b4f3gby6bfjiyl6ilxhifqzmwflz7d-Mopidy-Iris-3.31.2/lib
patching script interpreter paths in /nix/store/24b4f3gby6bfjiyl6ilxhifqzmwflz7d-Mopidy-Iris-3.31.2
/nix/store/24b4f3gby6bfjiyl6ilxhifqzmwflz7d-Mopidy-Iris-3.31.2/lib/python2.7/site-packages/mopidy_iris/system.sh: interpreter directive changed from "/bin/bash" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/24b4f3gby6bfjiyl6ilxhifqzmwflz7d-Mopidy-Iris-3.31.2...
/nix/store/24b4f3gby6bfjiyl6ilxhifqzmwflz7d-Mopidy-Iris-3.31.2
```
