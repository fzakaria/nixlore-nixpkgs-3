From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: 1.2.4 -> 1.2.5
Date: Fri, 24 Aug 2018 00:45:16 +0000
Message-ID: <45527.c415616289@nixpkgs.nixlore.dev>
In-Reply-To: <45527@nixpkgs.nixlore.dev>
References: <45527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45527#issuecomment-415616289
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45527&attempt_id=e25d7de6-cd3e-48c2-9c84-f07d199365aa)

Attempted: packer

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cbn8wdbbb98chqyn9abhnn5vsdayn76q-packer-1.2.5-bin
shrinking /nix/store/cbn8wdbbb98chqyn9abhnn5vsdayn76q-packer-1.2.5-bin/bin/packer
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/cbn8wdbbb98chqyn9abhnn5vsdayn76q-packer-1.2.5-bin/bin
patching script interpreter paths in /nix/store/cbn8wdbbb98chqyn9abhnn5vsdayn76q-packer-1.2.5-bin
checking for references to /build in /nix/store/cbn8wdbbb98chqyn9abhnn5vsdayn76q-packer-1.2.5-bin...
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
/nix/store/cbn8wdbbb98chqyn9abhnn5vsdayn76q-packer-1.2.5-bin
```
