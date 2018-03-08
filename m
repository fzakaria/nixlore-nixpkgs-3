From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cni: 0.5.2 -> 0.6.0
Date: Thu, 08 Mar 2018 15:20:14 +0000
Message-ID: <36502.c371518738@nixpkgs.nixlore.dev>
In-Reply-To: <36502@nixpkgs.nixlore.dev>
References: <36502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36502#issuecomment-371518738
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36502&attempt_id=49423ef6-66ce-4396-97d8-b474c8edf0fb)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/20rzgnqnxfx21j49wr48pd4p9wb0ai5z-cni-0.6.0/bin 
patching script interpreter paths in /nix/store/20rzgnqnxfx21j49wr48pd4p9wb0ai5z-cni-0.6.0
checking for references to /tmp/nix-build-cni-0.6.0.drv-0 in /nix/store/20rzgnqnxfx21j49wr48pd4p9wb0ai5z-cni-0.6.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/zj14mgvd33g2d81wymqi3ims5vdwlcdd-cni-0.6.0-plugins
shrinking /nix/store/zj14mgvd33g2d81wymqi3ims5vdwlcdd-cni-0.6.0-plugins/noop
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/zj14mgvd33g2d81wymqi3ims5vdwlcdd-cni-0.6.0-plugins
checking for references to /tmp/nix-build-cni-0.6.0.drv-0 in /nix/store/zj14mgvd33g2d81wymqi3ims5vdwlcdd-cni-0.6.0-plugins...
/nix/store/20rzgnqnxfx21j49wr48pd4p9wb0ai5z-cni-0.6.0
```
