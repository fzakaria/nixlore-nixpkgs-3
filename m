From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscenegraph: 3.6.2 -> 3.6.3
Date: Fri, 02 Nov 2018 11:29:51 +0000
Message-ID: <49641.c435350190@nixpkgs.nixlore.dev>
In-Reply-To: <49641@nixpkgs.nixlore.dev>
References: <49641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49641#issuecomment-435350190
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49641&attempt_id=97dc59a4-3582-47da-8979-1d9d1048837d)

Attempted: openscenegraph

Partial log (click to expand)
```
shrinking /nix/store/45014irzxy4zy35fncdwh500r5vsz329-openscenegraph-3.6.3/lib64/libosgAnimation.so.3.6.3
shrinking /nix/store/45014irzxy4zy35fncdwh500r5vsz329-openscenegraph-3.6.3/lib64/libosgShadow.so.3.6.3
shrinking /nix/store/45014irzxy4zy35fncdwh500r5vsz329-openscenegraph-3.6.3/lib64/libosgViewer.so.3.6.3
shrinking /nix/store/45014irzxy4zy35fncdwh500r5vsz329-openscenegraph-3.6.3/lib64/libosgTerrain.so.3.6.3
shrinking /nix/store/45014irzxy4zy35fncdwh500r5vsz329-openscenegraph-3.6.3/lib64/libosgManipulator.so.3.6.3
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/45014irzxy4zy35fncdwh500r5vsz329-openscenegraph-3.6.3/lib64
patching script interpreter paths in /nix/store/45014irzxy4zy35fncdwh500r5vsz329-openscenegraph-3.6.3
checking for references to /build in /nix/store/45014irzxy4zy35fncdwh500r5vsz329-openscenegraph-3.6.3...
moving /nix/store/45014irzxy4zy35fncdwh500r5vsz329-openscenegraph-3.6.3/lib64/* to /nix/store/45014irzxy4zy35fncdwh500r5vsz329-openscenegraph-3.6.3/lib
```
