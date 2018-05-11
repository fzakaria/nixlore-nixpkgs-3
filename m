From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland-protocols: 1.13 -> 1.14
Date: Fri, 11 May 2018 03:50:20 +0000
Message-ID: <40312.c388251838@nixpkgs.nixlore.dev>
In-Reply-To: <40312@nixpkgs.nixlore.dev>
References: <40312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40312#issuecomment-388251838
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40312&attempt_id=98c95aeb-7fad-4ca2-8fe7-bac4957135c2)

Attempted: wayland-protocols

Partial log (click to expand)
```
 /nix/store/nd8ijkm8p09bq995alsh124683590ss4-coreutils-8.29/bin/install -c -m 644  unstable/text-input/text-input-unstable-v1.xml '/nix/store/lgn1azqbrx5w8wjmv5jbvd5y45qhmycz-wayland-protocols-1.14/share/wayland-protocols/unstable/text-input'
 /nix/store/nd8ijkm8p09bq995alsh124683590ss4-coreutils-8.29/bin/mkdir -p '/nix/store/lgn1azqbrx5w8wjmv5jbvd5y45qhmycz-wayland-protocols-1.14/share/wayland-protocols/unstable/xwayland-keyboard-grab'
 /nix/store/nd8ijkm8p09bq995alsh124683590ss4-coreutils-8.29/bin/install -c -m 644  unstable/xwayland-keyboard-grab/xwayland-keyboard-grab-unstable-v1.xml '/nix/store/lgn1azqbrx5w8wjmv5jbvd5y45qhmycz-wayland-protocols-1.14/share/wayland-protocols/unstable/xwayland-keyboard-grab'
make[1]: Leaving directory '/build/wayland-protocols-1.14'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lgn1azqbrx5w8wjmv5jbvd5y45qhmycz-wayland-protocols-1.14
strip is /nix/store/w5sr51ad8kkm1smf8pxz5nfca271vzkw-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/lgn1azqbrx5w8wjmv5jbvd5y45qhmycz-wayland-protocols-1.14
checking for references to /build in /nix/store/lgn1azqbrx5w8wjmv5jbvd5y45qhmycz-wayland-protocols-1.14...
/nix/store/lgn1azqbrx5w8wjmv5jbvd5y45qhmycz-wayland-protocols-1.14
```
