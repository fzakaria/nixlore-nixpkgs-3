From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmrt, vaapi-intel-hybrid, vaapiIntel: init at 1.0.6, init at 1.0.2, add enableHybridCodec option
Date: Wed, 27 Jun 2018 20:24:01 +0000
Message-ID: <42673.c400816697@nixpkgs.nixlore.dev>
In-Reply-To: <42673@nixpkgs.nixlore.dev>
References: <42673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42673#issuecomment-400816697
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42673&attempt_id=d36d3d7e-da49-4e0e-9f68-55d85857777b)

Attempted: cmrt, vaapi-intel-hybrid, vaapiIntel

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z926n3f2nlnbysdihzsl4cpx1c0w5x2w-intel-hybrid-driver-1.0.2
shrinking /nix/store/z926n3f2nlnbysdihzsl4cpx1c0w5x2w-intel-hybrid-driver-1.0.2/lib/dri/hybrid_drv_video.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z926n3f2nlnbysdihzsl4cpx1c0w5x2w-intel-hybrid-driver-1.0.2/lib
patching script interpreter paths in /nix/store/z926n3f2nlnbysdihzsl4cpx1c0w5x2w-intel-hybrid-driver-1.0.2
checking for references to /build in /nix/store/z926n3f2nlnbysdihzsl4cpx1c0w5x2w-intel-hybrid-driver-1.0.2...
/nix/store/qd8vrrsp14lqlydsmh0qnapsik8vlkdx-cmrt-1.0.6
/nix/store/z926n3f2nlnbysdihzsl4cpx1c0w5x2w-intel-hybrid-driver-1.0.2
/nix/store/3x9pcnv2nxipiigan0pk01f7khv6vnwj-intel-vaapi-driver-2.1.0
```
