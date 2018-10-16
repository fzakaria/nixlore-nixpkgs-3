From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apparmor: 2.12.0 -> 2.13.1
Date: Tue, 16 Oct 2018 12:37:03 +0000
Message-ID: <48550.c430220519@nixpkgs.nixlore.dev>
In-Reply-To: <48550@nixpkgs.nixlore.dev>
References: <48550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48550#issuecomment-430220519
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48550&attempt_id=86a8908a-3bc0-425d-989e-b567d56d5212)

Attempted: systemd, libvirt, runc, libguestfs, lxc, apparmor-parser

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/b6zkv30jkmifak5dcqqvqm6shs4f3k9y-perl5.28.0-Sys-Virt-4.7.0/lib
patching script interpreter paths in /nix/store/b6zkv30jkmifak5dcqqvqm6shs4f3k9y-perl5.28.0-Sys-Virt-4.7.0
checking for references to /build in /nix/store/b6zkv30jkmifak5dcqqvqm6shs4f3k9y-perl5.28.0-Sys-Virt-4.7.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/36j758g406vvkapgdi3vmp73317965mr-perl5.28.0-Sys-Virt-4.7.0-devdoc
gzipping man pages under /nix/store/36j758g406vvkapgdi3vmp73317965mr-perl5.28.0-Sys-Virt-4.7.0-devdoc/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/36j758g406vvkapgdi3vmp73317965mr-perl5.28.0-Sys-Virt-4.7.0-devdoc
checking for references to /build in /nix/store/36j758g406vvkapgdi3vmp73317965mr-perl5.28.0-Sys-Virt-4.7.0-devdoc...
cannot build derivation '/nix/store/pg2j1x4znq9r17z84mipwi7jq94xbvxv-libguestfs-1.38.6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/pg2j1x4znq9r17z84mipwi7jq94xbvxv-libguestfs-1.38.6.drv' failed
```
