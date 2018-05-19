From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WireGuard: Make tools available on other platforms
Date: Sat, 19 May 2018 09:43:44 +0000
Message-ID: <40744.c390393271@nixpkgs.nixlore.dev>
In-Reply-To: <40744@nixpkgs.nixlore.dev>
References: <40744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40744#issuecomment-390393271
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40744&attempt_id=dea3d0c7-6a04-4b24-8a21-a0e244d23eae)

Attempted: wireguard-tools

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bam97p91r0pwbmf8dj9qb094y0xxqmxc-wireguard-tools-0.0.20180514
shrinking /nix/store/bam97p91r0pwbmf8dj9qb094y0xxqmxc-wireguard-tools-0.0.20180514/bin/wg
gzipping man pages under /nix/store/bam97p91r0pwbmf8dj9qb094y0xxqmxc-wireguard-tools-0.0.20180514/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bam97p91r0pwbmf8dj9qb094y0xxqmxc-wireguard-tools-0.0.20180514/lib  /nix/store/bam97p91r0pwbmf8dj9qb094y0xxqmxc-wireguard-tools-0.0.20180514/bin
patching script interpreter paths in /nix/store/bam97p91r0pwbmf8dj9qb094y0xxqmxc-wireguard-tools-0.0.20180514
/nix/store/bam97p91r0pwbmf8dj9qb094y0xxqmxc-wireguard-tools-0.0.20180514/bin/wg-quick: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/bam97p91r0pwbmf8dj9qb094y0xxqmxc-wireguard-tools-0.0.20180514...
/nix/store/bam97p91r0pwbmf8dj9qb094y0xxqmxc-wireguard-tools-0.0.20180514
```
