From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnatsd: init at 1.2.0
Date: Thu, 23 Aug 2018 20:45:46 +0000
Message-ID: <45351.c415565321@nixpkgs.nixlore.dev>
In-Reply-To: <45351@nixpkgs.nixlore.dev>
References: <45351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45351#issuecomment-415565321
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45351&attempt_id=9ddb542d-3937-44f2-bf6a-5217a26ec3be)

Attempted: gnatsd

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8n21nbxs04xgyl2a8xkdb5z9l0q6650y-gnatsd-1.2.0-bin
shrinking /nix/store/8n21nbxs04xgyl2a8xkdb5z9l0q6650y-gnatsd-1.2.0-bin/bin/gnatsd
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/8n21nbxs04xgyl2a8xkdb5z9l0q6650y-gnatsd-1.2.0-bin/bin
patching script interpreter paths in /nix/store/8n21nbxs04xgyl2a8xkdb5z9l0q6650y-gnatsd-1.2.0-bin
checking for references to /build in /nix/store/8n21nbxs04xgyl2a8xkdb5z9l0q6650y-gnatsd-1.2.0-bin...
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
/nix/store/8n21nbxs04xgyl2a8xkdb5z9l0q6650y-gnatsd-1.2.0-bin
```
