From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utillinux: fix build w/ncurses, which is ncursesw
Date: Thu, 09 Aug 2018 19:58:14 +0000
Message-ID: <44719.c411878132@nixpkgs.nixlore.dev>
In-Reply-To: <44719@nixpkgs.nixlore.dev>
References: <44719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44719#issuecomment-411878132
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44719&attempt_id=368dc7f1-2b5c-41e6-a658-022e16140ac4)

Attempted: utillinux

Partial log (click to expand)
```
cannot build derivation '/nix/store/b1f4rmillf2z5mqclq1b503l30mmpzr3-hexdump-1003.1-2008.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/5j91cbxf32m3j7rx7xxfx7fv28zqbsbh-script-1003.1-2008.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/p3vxwf8pn3i5wqhy3a4vjq9a5c4jjv21-whereis-1003.1-2008.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/rds0bpjjlpfq7y0ksb9r8j6n6nz9818g-write-1003.1-2008.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/3fm5d4mqbi5ylpy56v1765b5p9ibp7pq-fdisk-1003.1-2008.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/8zrd30w11fchypxrwpphnj0mpinx71jl-fsck-1003.1-2008.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/hpmw0v1b8x9n97jfsjpagqphi2cby4jz-mount-1003.1-2008.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/1r94im4fl8zb18lg472qzym86h1s0l4n-umount-1003.1-2008.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/xrsmhk3l09q3v4xrzwqzy4l19q6fz0zm-utillinux-1003.1-2008.drv': 13 dependencies couldn't be built
error: build of '/nix/store/xrsmhk3l09q3v4xrzwqzy4l19q6fz0zm-utillinux-1003.1-2008.drv' failed
```
