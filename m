From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skaffold: 0.16.0 -> 0.18.0
Date: Thu, 22 Nov 2018 20:51:10 +0000
Message-ID: <50922.c441118281@nixpkgs.nixlore.dev>
In-Reply-To: <50922@nixpkgs.nixlore.dev>
References: <50922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50922#issuecomment-441118281
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50922&attempt_id=e8536fd3-2f8a-4e11-a39c-f331287b9d0b)

Attempted: skaffold

Partial log (click to expand)
```
github.com/GoogleContainerTools/skaffold/cmd/skaffold
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l2w91d8yj50jvgzqzyf1p8fpfgjzbcx0-skaffold-0.18.0-bin
shrinking /nix/store/l2w91d8yj50jvgzqzyf1p8fpfgjzbcx0-skaffold-0.18.0-bin/bin/skaffold
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l2w91d8yj50jvgzqzyf1p8fpfgjzbcx0-skaffold-0.18.0-bin/bin
patching script interpreter paths in /nix/store/l2w91d8yj50jvgzqzyf1p8fpfgjzbcx0-skaffold-0.18.0-bin
checking for references to /build in /nix/store/l2w91d8yj50jvgzqzyf1p8fpfgjzbcx0-skaffold-0.18.0-bin...
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
```
