From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: 7.2.4 -> 7.2.5
Date: Thu, 26 Apr 2018 19:04:12 +0000
Message-ID: <39528.c384755743@nixpkgs.nixlore.dev>
In-Reply-To: <39528@nixpkgs.nixlore.dev>
References: <39528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39528#issuecomment-384755743
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39528&attempt_id=09c234d4-2253-45e0-818e-b8658138e5b7)

Attempted: php72

Partial log (click to expand)
```
/nix/store/zlkvhv6z2l08gawl8w2vnc7pb3v6p815-php-7.2.5/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/zlkvhv6z2l08gawl8w2vnc7pb3v6p815-php-7.2.5/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/zlkvhv6z2l08gawl8w2vnc7pb3v6p815-php-7.2.5/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/zlkvhv6z2l08gawl8w2vnc7pb3v6p815-php-7.2.5...
moving /nix/store/zlkvhv6z2l08gawl8w2vnc7pb3v6p815-php-7.2.5/sbin/* to /nix/store/zlkvhv6z2l08gawl8w2vnc7pb3v6p815-php-7.2.5/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/p3knik701gkgkl3w6kh951wwqfsklwqk-php-7.2.5-dev
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/p3knik701gkgkl3w6kh951wwqfsklwqk-php-7.2.5-dev
checking for references to /build in /nix/store/p3knik701gkgkl3w6kh951wwqfsklwqk-php-7.2.5-dev...
/nix/store/zlkvhv6z2l08gawl8w2vnc7pb3v6p815-php-7.2.5
```
