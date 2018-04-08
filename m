From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcp: 4.3.6-P1 -> 4.4.1
Date: Sun, 08 Apr 2018 02:38:14 +0000
Message-ID: <38588.c379514647@nixpkgs.nixlore.dev>
In-Reply-To: <38588@nixpkgs.nixlore.dev>
References: <38588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38588#issuecomment-379514647
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38588&attempt_id=12625de5-6b7a-4835-8927-fab78c15349e)

Attempted: dhcp

Partial log (click to expand)
```
shrinking /nix/store/b643y7jahnrmjnhrr7yd49l4njpxbqbj-dhcp-4.4.1/sbin/dhclient
shrinking /nix/store/b643y7jahnrmjnhrr7yd49l4njpxbqbj-dhcp-4.4.1/bin/omshell
gzipping man pages under /nix/store/b643y7jahnrmjnhrr7yd49l4njpxbqbj-dhcp-4.4.1/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/b643y7jahnrmjnhrr7yd49l4njpxbqbj-dhcp-4.4.1/lib  /nix/store/b643y7jahnrmjnhrr7yd49l4njpxbqbj-dhcp-4.4.1/bin  /nix/store/b643y7jahnrmjnhrr7yd49l4njpxbqbj-dhcp-4.4.1/sbin
patching script interpreter paths in /nix/store/b643y7jahnrmjnhrr7yd49l4njpxbqbj-dhcp-4.4.1
/nix/store/b643y7jahnrmjnhrr7yd49l4njpxbqbj-dhcp-4.4.1/sbin/.dhclient-script-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/b643y7jahnrmjnhrr7yd49l4njpxbqbj-dhcp-4.4.1...
moving /nix/store/b643y7jahnrmjnhrr7yd49l4njpxbqbj-dhcp-4.4.1/sbin/* to /nix/store/b643y7jahnrmjnhrr7yd49l4njpxbqbj-dhcp-4.4.1/bin
/nix/store/b643y7jahnrmjnhrr7yd49l4njpxbqbj-dhcp-4.4.1
```
