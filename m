From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: add kubectl zsh completion
Date: Wed, 04 Apr 2018 10:33:13 +0000
Message-ID: <38228.c378555463@nixpkgs.nixlore.dev>
In-Reply-To: <38228@nixpkgs.nixlore.dev>
References: <38228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38228#issuecomment-378555463
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38228&attempt_id=17b9b636-d2d8-406f-ad2f-222d29a093fa)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/gsr54qlw2irdkj4r09agna7bc3d7yc0x-kubernetes-1.9.1-man
checking for references to /tmp/nix-build-kubernetes-1.9.1.drv-0 in /nix/store/gsr54qlw2irdkj4r09agna7bc3d7yc0x-kubernetes-1.9.1-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/pfx8k0q2qlqnk8kjhxbf8yinrpv6waya-kubernetes-1.9.1-pause
shrinking /nix/store/pfx8k0q2qlqnk8kjhxbf8yinrpv6waya-kubernetes-1.9.1-pause/bin/pause
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pfx8k0q2qlqnk8kjhxbf8yinrpv6waya-kubernetes-1.9.1-pause/bin
patching script interpreter paths in /nix/store/pfx8k0q2qlqnk8kjhxbf8yinrpv6waya-kubernetes-1.9.1-pause
checking for references to /tmp/nix-build-kubernetes-1.9.1.drv-0 in /nix/store/pfx8k0q2qlqnk8kjhxbf8yinrpv6waya-kubernetes-1.9.1-pause...
/nix/store/fk7lcf3h8z7ikpib5i73kq5zxycd4clr-kubernetes-1.9.1
```
