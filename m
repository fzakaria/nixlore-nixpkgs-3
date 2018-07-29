From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Mopidy-Iris: 3.21.3 -> 3.23.0
Date: Sun, 29 Jul 2018 19:54:51 +0000
Message-ID: <43878.c408701504@nixpkgs.nixlore.dev>
In-Reply-To: <43878@nixpkgs.nixlore.dev>
References: <43878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43878#issuecomment-408701504
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43878&attempt_id=4c610ca1-8adb-4b41-8bef-c6f95f0028a2)

Attempted: mopidy-iris

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/3z1kgmsa4rab9zm04rbywrbhf54nw158-Mopidy-Iris-3.23.0
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3z1kgmsa4rab9zm04rbywrbhf54nw158-Mopidy-Iris-3.23.0/lib
patching script interpreter paths in /nix/store/3z1kgmsa4rab9zm04rbywrbhf54nw158-Mopidy-Iris-3.23.0
head: error writing 'standard output': Broken pipe
head: error writing 'standard output': Broken pipe
head: error writing 'standard output': Broken pipe
/nix/store/3z1kgmsa4rab9zm04rbywrbhf54nw158-Mopidy-Iris-3.23.0/lib/python2.7/site-packages/mopidy_iris/system.sh: interpreter directive changed from "/bin/bash" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/3z1kgmsa4rab9zm04rbywrbhf54nw158-Mopidy-Iris-3.23.0...
/nix/store/3z1kgmsa4rab9zm04rbywrbhf54nw158-Mopidy-Iris-3.23.0
```
