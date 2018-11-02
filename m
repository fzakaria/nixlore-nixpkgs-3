From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscenegraph: 3.6.2 -> 3.6.3
Date: Fri, 02 Nov 2018 11:16:18 +0000
Message-ID: <49641.c435347193@nixpkgs.nixlore.dev>
In-Reply-To: <49641@nixpkgs.nixlore.dev>
References: <49641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49641#issuecomment-435347193
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49641&attempt_id=4f322a78-7d5e-403d-b123-55b1f4a8d986)

Attempted: openscenegraph

Partial log (click to expand)
```
shrinking /nix/store/8isjbp4kvjmwk6x04djqwhnqc18y1khg-openscenegraph-3.6.3/lib64/libosgGA.so.3.6.3
shrinking /nix/store/8isjbp4kvjmwk6x04djqwhnqc18y1khg-openscenegraph-3.6.3/lib64/libosgUtil.so.3.6.3
shrinking /nix/store/8isjbp4kvjmwk6x04djqwhnqc18y1khg-openscenegraph-3.6.3/lib64/libosgDB.so.3.6.3
shrinking /nix/store/8isjbp4kvjmwk6x04djqwhnqc18y1khg-openscenegraph-3.6.3/lib64/libosg.so.3.6.3
shrinking /nix/store/8isjbp4kvjmwk6x04djqwhnqc18y1khg-openscenegraph-3.6.3/lib64/libOpenThreads.so.3.3.1
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8isjbp4kvjmwk6x04djqwhnqc18y1khg-openscenegraph-3.6.3/lib64
patching script interpreter paths in /nix/store/8isjbp4kvjmwk6x04djqwhnqc18y1khg-openscenegraph-3.6.3
checking for references to /build in /nix/store/8isjbp4kvjmwk6x04djqwhnqc18y1khg-openscenegraph-3.6.3...
moving /nix/store/8isjbp4kvjmwk6x04djqwhnqc18y1khg-openscenegraph-3.6.3/lib64/* to /nix/store/8isjbp4kvjmwk6x04djqwhnqc18y1khg-openscenegraph-3.6.3/lib
```
