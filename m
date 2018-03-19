From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browserpass: 2.0.11 -> 2.0.13
Date: Mon, 19 Mar 2018 23:29:23 +0000
Message-ID: <37387.c374420608@nixpkgs.nixlore.dev>
In-Reply-To: <37387@nixpkgs.nixlore.dev>
References: <37387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37387#issuecomment-374420608
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37387&attempt_id=e1c677d9-e168-4eb9-a8fa-f9e373b5788b)

Attempted: browserpass

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bh5ly65mdhb3y3vk6nky497z2qgqp9fw-browserpass-2.0.13-bin/lib  /nix/store/bh5ly65mdhb3y3vk6nky497z2qgqp9fw-browserpass-2.0.13-bin/bin
patching script interpreter paths in /nix/store/bh5ly65mdhb3y3vk6nky497z2qgqp9fw-browserpass-2.0.13-bin
checking for references to /build in /nix/store/bh5ly65mdhb3y3vk6nky497z2qgqp9fw-browserpass-2.0.13-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/x65bj6j20jcz6sa32gjnr7xwgjcznl9d-browserpass-2.0.13
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/x65bj6j20jcz6sa32gjnr7xwgjcznl9d-browserpass-2.0.13
/nix/store/x65bj6j20jcz6sa32gjnr7xwgjcznl9d-browserpass-2.0.13/share/go/src/github.com/dannyvankooten/browserpass/install.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/x65bj6j20jcz6sa32gjnr7xwgjcznl9d-browserpass-2.0.13...
/nix/store/bh5ly65mdhb3y3vk6nky497z2qgqp9fw-browserpass-2.0.13-bin
```
