From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgadmin: fix build
Date: Thu, 01 Mar 2018 14:43:14 +0000
Message-ID: <36166.c369613185@nixpkgs.nixlore.dev>
In-Reply-To: <36166@nixpkgs.nixlore.dev>
References: <36166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36166#issuecomment-369613185
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36166&attempt_id=3897947f-7388-493c-828e-afb3aa66be88)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-pgadmin3-1.22.2.drv-0/pgadmin3-1.22.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p5x1xd5sz256xg9sp5i6rb5wnj5xb8qx-pgadmin3-1.22.2
shrinking /nix/store/p5x1xd5sz256xg9sp5i6rb5wnj5xb8qx-pgadmin3-1.22.2/bin/pgadmin3
stripping (with flags -S) in /nix/store/p5x1xd5sz256xg9sp5i6rb5wnj5xb8qx-pgadmin3-1.22.2/bin 
patching script interpreter paths in /nix/store/p5x1xd5sz256xg9sp5i6rb5wnj5xb8qx-pgadmin3-1.22.2
checking for references to /tmp/nix-build-pgadmin3-1.22.2.drv-0 in /nix/store/p5x1xd5sz256xg9sp5i6rb5wnj5xb8qx-pgadmin3-1.22.2...
'/nix/store/nm7ky57kp4gfnps7biwx0mm0cwnysb2h-pgAdmin.desktop/share/applications' -> '/nix/store/p5x1xd5sz256xg9sp5i6rb5wnj5xb8qx-pgadmin3-1.22.2/share/applications'
'/nix/store/nm7ky57kp4gfnps7biwx0mm0cwnysb2h-pgAdmin.desktop/share/applications/pgAdmin.desktop' -> '/nix/store/p5x1xd5sz256xg9sp5i6rb5wnj5xb8qx-pgadmin3-1.22.2/share/applications/pgAdmin.desktop'
/nix/store/p5x1xd5sz256xg9sp5i6rb5wnj5xb8qx-pgadmin3-1.22.2
```
