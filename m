From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala: 0.36, 0.38 and 0.40 update point releases
Date: Mon, 21 May 2018 09:31:53 +0000
Message-ID: <40873.c390603476@nixpkgs.nixlore.dev>
In-Reply-To: <40873@nixpkgs.nixlore.dev>
References: <40873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40873#issuecomment-390603476
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40873&attempt_id=bb85c0c5-2e0b-40d5-9ddc-4caef9fc573b)

Attempted: vala

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n1fmc7d3f6hbjpmys3dsyhsk95xjbvjy-vala-0.38.9/lib  /nix/store/n1fmc7d3f6hbjpmys3dsyhsk95xjbvjy-vala-0.38.9/bin
patching script interpreter paths in /nix/store/n1fmc7d3f6hbjpmys3dsyhsk95xjbvjy-vala-0.38.9
/nix/store/n1fmc7d3f6hbjpmys3dsyhsk95xjbvjy-vala-0.38.9/bin/vala-gen-introspect-0.38: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/n1fmc7d3f6hbjpmys3dsyhsk95xjbvjy-vala-0.38.9...
shrinking RPATHs of ELF executables and libraries in /nix/store/x7ca44p4qrskvs75dn523xp63m9plxd8-vala-0.38.9-devdoc
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/x7ca44p4qrskvs75dn523xp63m9plxd8-vala-0.38.9-devdoc
checking for references to /build in /nix/store/x7ca44p4qrskvs75dn523xp63m9plxd8-vala-0.38.9-devdoc...
/nix/store/n1fmc7d3f6hbjpmys3dsyhsk95xjbvjy-vala-0.38.9
```
