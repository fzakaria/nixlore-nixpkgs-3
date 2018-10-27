From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Openjpeg Patching CVE-2018-7648
Date: Sat, 27 Oct 2018 14:08:28 +0000
Message-ID: <49262.c433623538@nixpkgs.nixlore.dev>
In-Reply-To: <49262@nixpkgs.nixlore.dev>
References: <49262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49262#issuecomment-433623538
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49262&attempt_id=854afcec-ecfe-484f-b7eb-bdc63e997afa)

Attempted: openjpeg

Partial log (click to expand)
```
Patching '/nix/store/byd5h2wsxi007gdrq9nilmzkfy9jlvfk-openjpeg-2.3.0-dev/lib/pkgconfig/libopenjp2.pc' includedir to output /nix/store/byd5h2wsxi007gdrq9nilmzkfy9jlvfk-openjpeg-2.3.0-dev
Patching '/nix/store/byd5h2wsxi007gdrq9nilmzkfy9jlvfk-openjpeg-2.3.0-dev/lib/pkgconfig/libopenjp3d.pc' includedir to output /nix/store/byd5h2wsxi007gdrq9nilmzkfy9jlvfk-openjpeg-2.3.0-dev
Patching '/nix/store/byd5h2wsxi007gdrq9nilmzkfy9jlvfk-openjpeg-2.3.0-dev/lib/pkgconfig/libopenjpwl.pc' includedir to output /nix/store/byd5h2wsxi007gdrq9nilmzkfy9jlvfk-openjpeg-2.3.0-dev
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/avf6a1cvksl0paf6dkn6kx4r372wqpwi-openjpeg-2.3.0/lib  /nix/store/avf6a1cvksl0paf6dkn6kx4r372wqpwi-openjpeg-2.3.0/bin
patching script interpreter paths in /nix/store/avf6a1cvksl0paf6dkn6kx4r372wqpwi-openjpeg-2.3.0
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/byd5h2wsxi007gdrq9nilmzkfy9jlvfk-openjpeg-2.3.0-dev/lib
patching script interpreter paths in /nix/store/byd5h2wsxi007gdrq9nilmzkfy9jlvfk-openjpeg-2.3.0-dev
/nix/store/avf6a1cvksl0paf6dkn6kx4r372wqpwi-openjpeg-2.3.0
```
