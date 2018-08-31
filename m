From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotcut: 18.08 -> 18.08.14
Date: Fri, 31 Aug 2018 13:16:43 +0000
Message-ID: <45862.c417660685@nixpkgs.nixlore.dev>
In-Reply-To: <45862@nixpkgs.nixlore.dev>
References: <45862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45862#issuecomment-417660685
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45862&attempt_id=9310515d-efc9-4800-ac90-64e6d9295fc8)

Attempted: shotcut

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/4nwl5ivhpvrzac0bwrpc4vgmbymdd74h-shotcut-18.08.14
shrinking /nix/store/4nwl5ivhpvrzac0bwrpc4vgmbymdd74h-shotcut-18.08.14/bin/.shotcut-wrapped
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4nwl5ivhpvrzac0bwrpc4vgmbymdd74h-shotcut-18.08.14/bin
patching script interpreter paths in /nix/store/4nwl5ivhpvrzac0bwrpc4vgmbymdd74h-shotcut-18.08.14
/nix/store/4nwl5ivhpvrzac0bwrpc4vgmbymdd74h-shotcut-18.08.14/share/shotcut/qml/export-edl/rebuild.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/4nwl5ivhpvrzac0bwrpc4vgmbymdd74h-shotcut-18.08.14...
postPatchMkspecs
postPatchMkspecs
/nix/store/4nwl5ivhpvrzac0bwrpc4vgmbymdd74h-shotcut-18.08.14
```
