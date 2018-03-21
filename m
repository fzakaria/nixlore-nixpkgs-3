From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xineUI: 0.99.9 -> 0.99.10
Date: Wed, 21 Mar 2018 15:24:37 +0000
Message-ID: <37574.c374977717@nixpkgs.nixlore.dev>
In-Reply-To: <37574@nixpkgs.nixlore.dev>
References: <37574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37574#issuecomment-374977717
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37574&attempt_id=b4e0b451-2d22-464b-8f79-c509ed55d628)

Attempted: xineUI

Partial log (click to expand)
```
shrinking /nix/store/h1dvaf9q67pjqwxbdxvf6l3jr3jr8abr-xine-ui-0.99.10/bin/xine-remote
shrinking /nix/store/h1dvaf9q67pjqwxbdxvf6l3jr3jr8abr-xine-ui-0.99.10/bin/xine
gzipping man pages under /nix/store/h1dvaf9q67pjqwxbdxvf6l3jr3jr8abr-xine-ui-0.99.10/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/h1dvaf9q67pjqwxbdxvf6l3jr3jr8abr-xine-ui-0.99.10/bin
patching script interpreter paths in /nix/store/h1dvaf9q67pjqwxbdxvf6l3jr3jr8abr-xine-ui-0.99.10
/nix/store/h1dvaf9q67pjqwxbdxvf6l3jr3jr8abr-xine-ui-0.99.10/bin/xine-bugreport: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/h1dvaf9q67pjqwxbdxvf6l3jr3jr8abr-xine-ui-0.99.10/bin/xine-check: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/h1dvaf9q67pjqwxbdxvf6l3jr3jr8abr-xine-ui-0.99.10...
/nix/store/h1dvaf9q67pjqwxbdxvf6l3jr3jr8abr-xine-ui-0.99.10
```
