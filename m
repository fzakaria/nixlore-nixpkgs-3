From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala: 0.36, 0.38 and 0.40 update point releases
Date: Tue, 22 May 2018 04:16:31 +0000
Message-ID: <40873.c390857580@nixpkgs.nixlore.dev>
In-Reply-To: <40873@nixpkgs.nixlore.dev>
References: <40873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40873#issuecomment-390857580
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40873&attempt_id=d089fe7d-a381-4b0e-ae3f-b2dcd5cf9945)

Attempted: vala

Partial log (click to expand)
```
gzipping man pages under /nix/store/n1fmc7d3f6hbjpmys3dsyhsk95xjbvjy-vala-0.38.9/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n1fmc7d3f6hbjpmys3dsyhsk95xjbvjy-vala-0.38.9/lib  /nix/store/n1fmc7d3f6hbjpmys3dsyhsk95xjbvjy-vala-0.38.9/bin
patching script interpreter paths in /nix/store/n1fmc7d3f6hbjpmys3dsyhsk95xjbvjy-vala-0.38.9
/nix/store/n1fmc7d3f6hbjpmys3dsyhsk95xjbvjy-vala-0.38.9/bin/vala-gen-introspect-0.38: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/n1fmc7d3f6hbjpmys3dsyhsk95xjbvjy-vala-0.38.9...
shrinking RPATHs of ELF executables and libraries in /nix/store/x7ca44p4qrskvs75dn523xp63m9plxd8-vala-0.38.9-devdoc
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/x7ca44p4qrskvs75dn523xp63m9plxd8-vala-0.38.9-devdoc
checking for references to /build in /nix/store/x7ca44p4qrskvs75dn523xp63m9plxd8-vala-0.38.9-devdoc...
```
