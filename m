From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdrm: 2.4.94 -> 2.4.96
Date: Sat, 27 Oct 2018 17:38:17 +0000
Message-ID: <49292.c433640433@nixpkgs.nixlore.dev>
In-Reply-To: <49292@nixpkgs.nixlore.dev>
References: <49292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49292#issuecomment-433640433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49292&attempt_id=c406a9c6-f483-4284-a306-411e1651cc0b)

Attempted: libdrm

Partial log (click to expand)
```
shrinking /nix/store/vswvy2jrrdv6v5b71lc6xcf5ch9yg0bd-libdrm-2.4.96-bin/bin/modeprint
shrinking /nix/store/vswvy2jrrdv6v5b71lc6xcf5ch9yg0bd-libdrm-2.4.96-bin/bin/vbltest
shrinking /nix/store/vswvy2jrrdv6v5b71lc6xcf5ch9yg0bd-libdrm-2.4.96-bin/bin/kms-steal-crtc
shrinking /nix/store/vswvy2jrrdv6v5b71lc6xcf5ch9yg0bd-libdrm-2.4.96-bin/bin/kms-universal-planes
shrinking /nix/store/vswvy2jrrdv6v5b71lc6xcf5ch9yg0bd-libdrm-2.4.96-bin/bin/kmstest
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vswvy2jrrdv6v5b71lc6xcf5ch9yg0bd-libdrm-2.4.96-bin/bin
patching script interpreter paths in /nix/store/vswvy2jrrdv6v5b71lc6xcf5ch9yg0bd-libdrm-2.4.96-bin
checking for references to /build in /nix/store/vswvy2jrrdv6v5b71lc6xcf5ch9yg0bd-libdrm-2.4.96-bin...
/nix/store/xld430fa019pv7ap5bclh9a866vv32rz-libdrm-2.4.96
```
