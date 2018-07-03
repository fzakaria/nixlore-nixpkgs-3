From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 2.3.1 -> 2.3.2
Date: Tue, 03 Jul 2018 21:07:52 +0000
Message-ID: <42941.c402292211@nixpkgs.nixlore.dev>
In-Reply-To: <42941@nixpkgs.nixlore.dev>
References: <42941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42941#issuecomment-402292211
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42941&attempt_id=9c5a0fe9-1f54-43ee-ac63-0616c2a9242b)

Attempted: xpra

Partial log (click to expand)
```
/nix/store/0f7ymzcnha0kan0nwqrwx4vqd89sj37w-xpra-2.3.2/lib/xpra/gnome-open: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/0f7ymzcnha0kan0nwqrwx4vqd89sj37w-xpra-2.3.2/lib/xpra/gvfs-open: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/0f7ymzcnha0kan0nwqrwx4vqd89sj37w-xpra-2.3.2/lib/xpra/xdg-open: interpreter directive changed from "/usr/bin/env python" to "/nix/store/fh8z4sniyv18b4jf32f3gnn862bvwc3f-python-2.7.15/bin/python"
checking for references to /build in /nix/store/0f7ymzcnha0kan0nwqrwx4vqd89sj37w-xpra-2.3.2...
wrapping `/nix/store/0f7ymzcnha0kan0nwqrwx4vqd89sj37w-xpra-2.3.2/bin/.xpra-wrapped'...
wrapping `/nix/store/0f7ymzcnha0kan0nwqrwx4vqd89sj37w-xpra-2.3.2/bin/xpra_browser'...
wrapping `/nix/store/0f7ymzcnha0kan0nwqrwx4vqd89sj37w-xpra-2.3.2/bin/xpra_launcher'...
wrapping `/nix/store/0f7ymzcnha0kan0nwqrwx4vqd89sj37w-xpra-2.3.2/bin/xpra_signal_listener'...
running install tests
/nix/store/0f7ymzcnha0kan0nwqrwx4vqd89sj37w-xpra-2.3.2
```
