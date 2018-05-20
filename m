From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simpleitk: 1.0.0 -> 1.1.0
Date: Sun, 20 May 2018 20:46:53 +0000
Message-ID: <40832.c390511213@nixpkgs.nixlore.dev>
In-Reply-To: <40832@nixpkgs.nixlore.dev>
References: <40832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40832#issuecomment-390511213
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40832&attempt_id=4bade695-c3ce-4f32-8bef-988026c5aad6)

Attempted: simpleitk

Partial log (click to expand)
```
shrinking /nix/store/926vcv62wgj9nyj4z4yw6hxi64yaqha8-simpleitk-1.1.0/lib/libSimpleITK_ITKTransform-1.1.so.1
shrinking /nix/store/926vcv62wgj9nyj4z4yw6hxi64yaqha8-simpleitk-1.1.0/lib/libSimpleITK_ITKWatersheds-1.1.so.1
shrinking /nix/store/926vcv62wgj9nyj4z4yw6hxi64yaqha8-simpleitk-1.1.0/lib/libSimpleITKBasicFilters1-1.1.so.1
shrinking /nix/store/926vcv62wgj9nyj4z4yw6hxi64yaqha8-simpleitk-1.1.0/lib/libSimpleITKIO-1.1.so.1
shrinking /nix/store/926vcv62wgj9nyj4z4yw6hxi64yaqha8-simpleitk-1.1.0/lib/libSimpleITKRegistration-1.1.so.1
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/926vcv62wgj9nyj4z4yw6hxi64yaqha8-simpleitk-1.1.0/lib
patching script interpreter paths in /nix/store/926vcv62wgj9nyj4z4yw6hxi64yaqha8-simpleitk-1.1.0
checking for references to /build in /nix/store/926vcv62wgj9nyj4z4yw6hxi64yaqha8-simpleitk-1.1.0...
/nix/store/926vcv62wgj9nyj4z4yw6hxi64yaqha8-simpleitk-1.1.0
```
