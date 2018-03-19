From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgit: wrap python scripts
Date: Mon, 19 Mar 2018 22:38:35 +0000
Message-ID: <37384.c374408253@nixpkgs.nixlore.dev>
In-Reply-To: <37384@nixpkgs.nixlore.dev>
References: <37384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37384#issuecomment-374408253
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37384&attempt_id=8973b66d-971d-4af4-821f-22fc2a2a943e)

Attempted: cgit

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/1d6rdhp7j3jnj5bqks6yz0ahz7b05cwp-cgit-1.1/lib
patching script interpreter paths in /nix/store/1d6rdhp7j3jnj5bqks6yz0ahz7b05cwp-cgit-1.1
/nix/store/1d6rdhp7j3jnj5bqks6yz0ahz7b05cwp-cgit-1.1/lib/cgit/filters/syntax-highlighting.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/1d6rdhp7j3jnj5bqks6yz0ahz7b05cwp-cgit-1.1/lib/cgit/filters/html-converters/txt2html: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/1d6rdhp7j3jnj5bqks6yz0ahz7b05cwp-cgit-1.1/lib/cgit/filters/html-converters/rst2html: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/1d6rdhp7j3jnj5bqks6yz0ahz7b05cwp-cgit-1.1/lib/cgit/filters/html-converters/man2html: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/1d6rdhp7j3jnj5bqks6yz0ahz7b05cwp-cgit-1.1/lib/cgit/filters/commit-links.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/1d6rdhp7j3jnj5bqks6yz0ahz7b05cwp-cgit-1.1/lib/cgit/filters/about-formatting.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/1d6rdhp7j3jnj5bqks6yz0ahz7b05cwp-cgit-1.1...
/nix/store/1d6rdhp7j3jnj5bqks6yz0ahz7b05cwp-cgit-1.1
```
