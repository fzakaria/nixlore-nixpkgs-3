From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neofetch: 3.4.0 -> 4.0.0
Date: Thu, 17 May 2018 23:22:24 +0000
Message-ID: <40651.c390043768@nixpkgs.nixlore.dev>
In-Reply-To: <40651@nixpkgs.nixlore.dev>
References: <40651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40651#issuecomment-390043768
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40651&attempt_id=98e18f03-a3cd-411d-8a2f-1df3114d49b1)

Attempted: neofetch

Partial log (click to expand)
```
install flags: install PREFIX=\$\(out\) SYSCONFDIR=\$\(out\)/etc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pavi2ggvkbn7gm83i2dj3m38s8gasc8k-neofetch-4.0.0
gzipping man pages under /nix/store/pavi2ggvkbn7gm83i2dj3m38s8gasc8k-neofetch-4.0.0/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pavi2ggvkbn7gm83i2dj3m38s8gasc8k-neofetch-4.0.0/bin
patching script interpreter paths in /nix/store/pavi2ggvkbn7gm83i2dj3m38s8gasc8k-neofetch-4.0.0
/nix/store/pavi2ggvkbn7gm83i2dj3m38s8gasc8k-neofetch-4.0.0/bin/neofetch: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/pavi2ggvkbn7gm83i2dj3m38s8gasc8k-neofetch-4.0.0...
/nix/store/pavi2ggvkbn7gm83i2dj3m38s8gasc8k-neofetch-4.0.0
```
