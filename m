From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: clean up, wrap w/ wireguard-go on Darwin
Date: Tue, 22 May 2018 01:41:24 +0000
Message-ID: <40907.c390835946@nixpkgs.nixlore.dev>
In-Reply-To: <40907@nixpkgs.nixlore.dev>
References: <40907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40907#issuecomment-390835946
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40907&attempt_id=47bd19b9-8145-47db-ba0b-468bb0a7ecfa)

Attempted: wireguard-tools

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/70zharrb5mrbxlwwc3paixlxq624rsy2-wireguard-tools-0.0.20180519
shrinking /nix/store/70zharrb5mrbxlwwc3paixlxq624rsy2-wireguard-tools-0.0.20180519/bin/wg
gzipping man pages under /nix/store/70zharrb5mrbxlwwc3paixlxq624rsy2-wireguard-tools-0.0.20180519/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/70zharrb5mrbxlwwc3paixlxq624rsy2-wireguard-tools-0.0.20180519/lib  /nix/store/70zharrb5mrbxlwwc3paixlxq624rsy2-wireguard-tools-0.0.20180519/bin
patching script interpreter paths in /nix/store/70zharrb5mrbxlwwc3paixlxq624rsy2-wireguard-tools-0.0.20180519
/nix/store/70zharrb5mrbxlwwc3paixlxq624rsy2-wireguard-tools-0.0.20180519/bin/wg-quick: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/70zharrb5mrbxlwwc3paixlxq624rsy2-wireguard-tools-0.0.20180519...
/nix/store/70zharrb5mrbxlwwc3paixlxq624rsy2-wireguard-tools-0.0.20180519
```
