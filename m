From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subberthehut: init at 20
Date: Thu, 23 Aug 2018 08:54:58 +0000
Message-ID: <45366.c415342931@nixpkgs.nixlore.dev>
In-Reply-To: <45366@nixpkgs.nixlore.dev>
References: <45366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45366#issuecomment-415342931
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45366&attempt_id=1e93460c-1a4c-4d5d-9448-a073fe6530e9)

Attempted: subberthehut

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rnvdk926xmfj7wd0jpwks1bvsg6dz9z2-subberthehut-20
shrinking /nix/store/rnvdk926xmfj7wd0jpwks1bvsg6dz9z2-subberthehut-20/bin/subberthehut
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/rnvdk926xmfj7wd0jpwks1bvsg6dz9z2-subberthehut-20/bin
patching script interpreter paths in /nix/store/rnvdk926xmfj7wd0jpwks1bvsg6dz9z2-subberthehut-20
checking for references to /build in /nix/store/rnvdk926xmfj7wd0jpwks1bvsg6dz9z2-subberthehut-20...
/nix/store/rnvdk926xmfj7wd0jpwks1bvsg6dz9z2-subberthehut-20
```
