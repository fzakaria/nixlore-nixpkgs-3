From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hub: 2.5.1 -> 2.6.0, cleanup a bit
Date: Wed, 31 Oct 2018 18:29:57 +0000
Message-ID: <49503.c434798314@nixpkgs.nixlore.dev>
In-Reply-To: <49503@nixpkgs.nixlore.dev>
References: <49503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49503#issuecomment-434798314
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49503&attempt_id=7a27c9da-833a-43e0-be69-7cc39c83bec6)

Attempted: gitAndTools.hub

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xzy7xi5xjdqlrj84vynzvx4r6p1b29j4-hub-2.6.0-bin
shrinking /nix/store/xzy7xi5xjdqlrj84vynzvx4r6p1b29j4-hub-2.6.0-bin/bin/hub
gzipping man pages under /nix/store/xzy7xi5xjdqlrj84vynzvx4r6p1b29j4-hub-2.6.0-bin/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xzy7xi5xjdqlrj84vynzvx4r6p1b29j4-hub-2.6.0-bin/bin
patching script interpreter paths in /nix/store/xzy7xi5xjdqlrj84vynzvx4r6p1b29j4-hub-2.6.0-bin
checking for references to /build in /nix/store/xzy7xi5xjdqlrj84vynzvx4r6p1b29j4-hub-2.6.0-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
/nix/store/xzy7xi5xjdqlrj84vynzvx4r6p1b29j4-hub-2.6.0-bin
```
