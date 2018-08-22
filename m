From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase: 2.1.0 -> 2.5.0
Date: Wed, 22 Aug 2018 20:13:05 +0000
Message-ID: <44698.c415164039@nixpkgs.nixlore.dev>
In-Reply-To: <44698@nixpkgs.nixlore.dev>
References: <44698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44698#issuecomment-415164039
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44698&attempt_id=5e8dd865-d982-429c-bdde-ea55eb88e4f4)

Attempted: keybase

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vn0yiljaxzm8cjspfy94f3dwm3b73r9q-keybase-2.5.0-bin
shrinking /nix/store/vn0yiljaxzm8cjspfy94f3dwm3b73r9q-keybase-2.5.0-bin/bin/keybase
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/vn0yiljaxzm8cjspfy94f3dwm3b73r9q-keybase-2.5.0-bin/bin
patching script interpreter paths in /nix/store/vn0yiljaxzm8cjspfy94f3dwm3b73r9q-keybase-2.5.0-bin
checking for references to /build in /nix/store/vn0yiljaxzm8cjspfy94f3dwm3b73r9q-keybase-2.5.0-bin...
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
/nix/store/vn0yiljaxzm8cjspfy94f3dwm3b73r9q-keybase-2.5.0-bin
```
