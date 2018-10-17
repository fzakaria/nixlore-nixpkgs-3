From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfs-utils: add python3 to buildInputs
Date: Wed, 17 Oct 2018 08:35:16 +0000
Message-ID: <48611.c430539674@nixpkgs.nixlore.dev>
In-Reply-To: <48611@nixpkgs.nixlore.dev>
References: <48611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48611#issuecomment-430539674
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48611&attempt_id=f54616ef-ee8a-4369-8654-b90621d2d1e3)

Attempted: nfs-utils

Partial log (click to expand)
```
shrinking /nix/store/cwa96n59nfllry5ir667z8ng20jdr36d-nfs-utils-2.3.3-lib/lib/libnfsidmap.so.1.0.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cwa96n59nfllry5ir667z8ng20jdr36d-nfs-utils-2.3.3-lib/lib
patching script interpreter paths in /nix/store/cwa96n59nfllry5ir667z8ng20jdr36d-nfs-utils-2.3.3-lib
checking for references to /build in /nix/store/cwa96n59nfllry5ir667z8ng20jdr36d-nfs-utils-2.3.3-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/4lgza17i5zgjb9gw9zr1jg9ajvw38g9m-nfs-utils-2.3.3-man
gzipping man pages under /nix/store/4lgza17i5zgjb9gw9zr1jg9ajvw38g9m-nfs-utils-2.3.3-man/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/4lgza17i5zgjb9gw9zr1jg9ajvw38g9m-nfs-utils-2.3.3-man
checking for references to /build in /nix/store/4lgza17i5zgjb9gw9zr1jg9ajvw38g9m-nfs-utils-2.3.3-man...
```
