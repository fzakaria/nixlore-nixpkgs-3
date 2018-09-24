From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: update to fix nspawn containers
Date: Mon, 24 Sep 2018 12:49:20 +0000
Message-ID: <47264.c423963065@nixpkgs.nixlore.dev>
In-Reply-To: <47264@nixpkgs.nixlore.dev>
References: <47264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47264#issuecomment-423963065
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47264&attempt_id=2abd3b0a-b058-4c32-8a72-bf4e021d1c8b)

Attempted: systemd

Partial log (click to expand)
```
gzipping man pages under /nix/store/p2y5siyz8d3wnmq53dxar7xyr3x4ggcb-systemd-239-man/share/man/
strip is /nix/store/338kyqvbhhyr0qayq3mv01k0axc1sld4-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/p2y5siyz8d3wnmq53dxar7xyr3x4ggcb-systemd-239-man
checking for references to /build in /nix/store/p2y5siyz8d3wnmq53dxar7xyr3x4ggcb-systemd-239-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/g5s2zy3p8xcr0rx5hk9rp27nsib948sk-systemd-239-dev
strip is /nix/store/338kyqvbhhyr0qayq3mv01k0axc1sld4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g5s2zy3p8xcr0rx5hk9rp27nsib948sk-systemd-239-dev/lib
patching script interpreter paths in /nix/store/g5s2zy3p8xcr0rx5hk9rp27nsib948sk-systemd-239-dev
checking for references to /build in /nix/store/g5s2zy3p8xcr0rx5hk9rp27nsib948sk-systemd-239-dev...
/nix/store/xn18b5ar9xjc9rm4slsc3ddmq35im7js-systemd-239
```
