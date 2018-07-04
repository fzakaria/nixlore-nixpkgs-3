From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.pluma: 1.21.0 -> 1.21.1
Date: Wed, 04 Jul 2018 03:02:21 +0000
Message-ID: <42966.c402349533@nixpkgs.nixlore.dev>
In-Reply-To: <42966@nixpkgs.nixlore.dev>
References: <42966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42966#issuecomment-402349533
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42966&attempt_id=064e73ec-9336-4df1-94c0-00b7c0a0c2b1)

Attempted: mate.pluma

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/qv4p1mlbwak5d9yrpx9asi95nyjqfcss-pluma-1.21.1/lib  /nix/store/qv4p1mlbwak5d9yrpx9asi95nyjqfcss-pluma-1.21.1/libexec  /nix/store/qv4p1mlbwak5d9yrpx9asi95nyjqfcss-pluma-1.21.1/bin
patching script interpreter paths in /nix/store/qv4p1mlbwak5d9yrpx9asi95nyjqfcss-pluma-1.21.1
/nix/store/qv4p1mlbwak5d9yrpx9asi95nyjqfcss-pluma-1.21.1/share/pluma/plugins/externaltools/tools/build: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/qv4p1mlbwak5d9yrpx9asi95nyjqfcss-pluma-1.21.1/share/pluma/plugins/externaltools/tools/open-terminal-here: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/qv4p1mlbwak5d9yrpx9asi95nyjqfcss-pluma-1.21.1/share/pluma/plugins/externaltools/tools/remove-trailing-spaces: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/qv4p1mlbwak5d9yrpx9asi95nyjqfcss-pluma-1.21.1/share/pluma/plugins/externaltools/tools/run-command: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/qv4p1mlbwak5d9yrpx9asi95nyjqfcss-pluma-1.21.1/share/pluma/plugins/externaltools/tools/search-recursive: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/qv4p1mlbwak5d9yrpx9asi95nyjqfcss-pluma-1.21.1/share/pluma/plugins/externaltools/tools/switch-c: interpreter directive changed from "/usr/bin/python" to "/nix/store/d3aa78jf7pm9lk6ad67x4f21a068dxn6-python-2.7.15/bin/python"
/nix/store/qv4p1mlbwak5d9yrpx9asi95nyjqfcss-pluma-1.21.1/libexec/pluma/.pluma-bugreport.sh-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/qv4p1mlbwak5d9yrpx9asi95nyjqfcss-pluma-1.21.1...
```
