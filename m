From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3lock-pixeled: 1.1.0 -> 1.2.0
Date: Sat, 14 Apr 2018 21:55:39 +0000
Message-ID: <38951.c381363265@nixpkgs.nixlore.dev>
In-Reply-To: <38951@nixpkgs.nixlore.dev>
References: <38951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38951#issuecomment-381363265
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38951&attempt_id=ff3f4d3b-fdb6-4725-856e-d494fa7cb8b6)

Attempted: i3lock-pixeled

Partial log (click to expand)
```
mkdir -p /nix/store/5vqbhlgcza5c1nk0sy0xpg28qksdsx8x-i3lock-pixeled-1.2.0/bin
cp i3lock-pixeled /nix/store/5vqbhlgcza5c1nk0sy0xpg28qksdsx8x-i3lock-pixeled-1.2.0/bin/i3lock-pixeled
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5vqbhlgcza5c1nk0sy0xpg28qksdsx8x-i3lock-pixeled-1.2.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5vqbhlgcza5c1nk0sy0xpg28qksdsx8x-i3lock-pixeled-1.2.0/bin 
patching script interpreter paths in /nix/store/5vqbhlgcza5c1nk0sy0xpg28qksdsx8x-i3lock-pixeled-1.2.0
/nix/store/5vqbhlgcza5c1nk0sy0xpg28qksdsx8x-i3lock-pixeled-1.2.0/bin/i3lock-pixeled: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/5vqbhlgcza5c1nk0sy0xpg28qksdsx8x-i3lock-pixeled-1.2.0...
/nix/store/5vqbhlgcza5c1nk0sy0xpg28qksdsx8x-i3lock-pixeled-1.2.0
```
