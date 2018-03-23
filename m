From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpid-cpp: fix build
Date: Fri, 23 Mar 2018 23:33:40 +0000
Message-ID: <37717.c375824909@nixpkgs.nixlore.dev>
In-Reply-To: <37717@nixpkgs.nixlore.dev>
References: <37717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37717#issuecomment-375824909
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37717&attempt_id=4fdfd220-1a1e-4953-a4dc-48b20e23f380)

Attempted: qpid-cpp

Partial log (click to expand)
```
gzipping man pages under /nix/store/1jg56ngd3vkrqvh4fkgq894kcw1axml3-qpid-cpp-1.37.0/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1jg56ngd3vkrqvh4fkgq894kcw1axml3-qpid-cpp-1.37.0/lib  /nix/store/1jg56ngd3vkrqvh4fkgq894kcw1axml3-qpid-cpp-1.37.0/lib64  /nix/store/1jg56ngd3vkrqvh4fkgq894kcw1axml3-qpid-cpp-1.37.0/libexec  /nix/store/1jg56ngd3vkrqvh4fkgq894kcw1axml3-qpid-cpp-1.37.0/bin  /nix/store/1jg56ngd3vkrqvh4fkgq894kcw1axml3-qpid-cpp-1.37.0/sbin
patching script interpreter paths in /nix/store/1jg56ngd3vkrqvh4fkgq894kcw1axml3-qpid-cpp-1.37.0
/nix/store/1jg56ngd3vkrqvh4fkgq894kcw1axml3-qpid-cpp-1.37.0/etc/rc.d/init.d/qpidd: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/1jg56ngd3vkrqvh4fkgq894kcw1axml3-qpid-cpp-1.37.0/etc/rc.d/init.d/qpidd-primary: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/1jg56ngd3vkrqvh4fkgq894kcw1axml3-qpid-cpp-1.37.0/libexec/qpid-qls-analyze: interpreter directive changed from "/usr/bin/env python" to "/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/bin/python"
checking for references to /tmp/nix-build-qpid-cpp-1.37.0.drv-0 in /nix/store/1jg56ngd3vkrqvh4fkgq894kcw1axml3-qpid-cpp-1.37.0...
moving /nix/store/1jg56ngd3vkrqvh4fkgq894kcw1axml3-qpid-cpp-1.37.0/sbin/* to /nix/store/1jg56ngd3vkrqvh4fkgq894kcw1axml3-qpid-cpp-1.37.0/bin
moving /nix/store/1jg56ngd3vkrqvh4fkgq894kcw1axml3-qpid-cpp-1.37.0/lib64/* to /nix/store/1jg56ngd3vkrqvh4fkgq894kcw1axml3-qpid-cpp-1.37.0/lib
```
