From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfan: Add darwin support
Date: Tue, 14 Aug 2018 08:37:48 +0000
Message-ID: <45008.c412797721@nixpkgs.nixlore.dev>
In-Reply-To: <45008@nixpkgs.nixlore.dev>
References: <45008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45008#issuecomment-412797721
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45008&attempt_id=78f46bfc-f5cf-48c3-9d47-851e45f50402)

Attempted: gfan

Partial log (click to expand)
```
ln -s gfan gfan_list
ln -s gfan gfan_version
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rgibm71pra0hz70kgsbvlng5qydn4vz8-gfan-0.6.2
shrinking /nix/store/rgibm71pra0hz70kgsbvlng5qydn4vz8-gfan-0.6.2/bin/gfan
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rgibm71pra0hz70kgsbvlng5qydn4vz8-gfan-0.6.2/bin
patching script interpreter paths in /nix/store/rgibm71pra0hz70kgsbvlng5qydn4vz8-gfan-0.6.2
checking for references to /build in /nix/store/rgibm71pra0hz70kgsbvlng5qydn4vz8-gfan-0.6.2...
/nix/store/rgibm71pra0hz70kgsbvlng5qydn4vz8-gfan-0.6.2
```
