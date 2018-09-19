From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimage-run: Support type-1 Appimages
Date: Wed, 19 Sep 2018 16:37:57 +0000
Message-ID: <45973.c422872068@nixpkgs.nixlore.dev>
In-Reply-To: <45973@nixpkgs.nixlore.dev>
References: <45973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45973#issuecomment-422872068
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45973&attempt_id=90e84738-89a7-4731-ab4e-15b41aff9c1a)

Attempted: appimage-run

Partial log (click to expand)
```
collision between `/nix/store/a9s3illr7jjjbw70llc9wdnv5i9c2rkz-mesa-noglu-18.1.7/lib/libwayland-egl.so.1.0.0' and `/nix/store/r2hy4ci229mcgzq62hpp0a2pjnjhrhiw-wayland-1.15.0/lib/libwayland-egl.so.1.0.0'
collision between `/nix/store/a9s3illr7jjjbw70llc9wdnv5i9c2rkz-mesa-noglu-18.1.7/lib/libwayland-egl.so.1' and `/nix/store/r2hy4ci229mcgzq62hpp0a2pjnjhrhiw-wayland-1.15.0/lib/libwayland-egl.so.1'
collision between `/nix/store/a9s3illr7jjjbw70llc9wdnv5i9c2rkz-mesa-noglu-18.1.7/lib/libwayland-egl.so' and `/nix/store/r2hy4ci229mcgzq62hpp0a2pjnjhrhiw-wayland-1.15.0/lib/libwayland-egl.so'
collision between `/nix/store/a9s3illr7jjjbw70llc9wdnv5i9c2rkz-mesa-noglu-18.1.7/lib/libwayland-egl.la' and `/nix/store/r2hy4ci229mcgzq62hpp0a2pjnjhrhiw-wayland-1.15.0/lib/libwayland-egl.la'
collision between `/nix/store/1qwavpfqvvbhd290hhg3mxll39addybr-librsvg-2.42.4/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache' and `/nix/store/n3k1rpvzsnrjlh0kdz5k4y9y4kjksr7d-gdk-pixbuf-2.36.12/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache'
created 4865 symlinks in user environment
building '/nix/store/ha79fxhvl3p6isg5y7rn2v40ni4pwhss-appimage-run-fhs.drv'...
building '/nix/store/w8jfz306vij1j0jq64i0vgmn592920bf-appimage-run-init.drv'...
building '/nix/store/ddbvwn7xl380fk79dsjszxc9klcc70sv-appimage-run.drv'...
/nix/store/nfs8af9ff3rp67w2h153v5s2525yag28-appimage-run
```
