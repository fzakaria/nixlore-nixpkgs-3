From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Treewide: use HTTPS for repo.or.cz and SF.net
Date: Sat, 24 Nov 2018 19:20:10 +0000
Message-ID: <50989.c441389809@nixpkgs.nixlore.dev>
In-Reply-To: <50989@nixpkgs.nixlore.dev>
References: <50989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50989#issuecomment-441389809
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50989&attempt_id=cd77f670-39e6-47ba-af2e-1475a0cd58b7)

Attempted: a2jmidid

Partial log (click to expand)
```
shrinking /nix/store/ij0c7gr3q3sdml9vk89ryiqiqhg8cx0s-a2jmidid-8/bin/a2jmidi_bridge
shrinking /nix/store/ij0c7gr3q3sdml9vk89ryiqiqhg8cx0s-a2jmidid-8/bin/j2amidi_bridge
gzipping man pages under /nix/store/ij0c7gr3q3sdml9vk89ryiqiqhg8cx0s-a2jmidid-8/share/man/
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ij0c7gr3q3sdml9vk89ryiqiqhg8cx0s-a2jmidid-8/bin
patching script interpreter paths in /nix/store/ij0c7gr3q3sdml9vk89ryiqiqhg8cx0s-a2jmidid-8
/nix/store/ij0c7gr3q3sdml9vk89ryiqiqhg8cx0s-a2jmidid-8/bin/a2j: interpreter directive changed from "/bin/sh" to "/nix/store/n2hjbpkf4c0m48945ivxs3lmsczzw2rg-bash-4.4-p23/bin/sh"
/nix/store/ij0c7gr3q3sdml9vk89ryiqiqhg8cx0s-a2jmidid-8/bin/.a2j_control-wrapped: interpreter directive changed from "/usr/bin/env python" to "/nix/store/irrwwhym6v41phf2707jb8nccf6jzai3-python-2.7.15/bin/python"
checking for references to /build in /nix/store/ij0c7gr3q3sdml9vk89ryiqiqhg8cx0s-a2jmidid-8...
/nix/store/ij0c7gr3q3sdml9vk89ryiqiqhg8cx0s-a2jmidid-8
```
