From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: 1.2.4 -> 1.2.5
Date: Fri, 24 Aug 2018 00:45:27 +0000
Message-ID: <45527.c415616321@nixpkgs.nixlore.dev>
In-Reply-To: <45527@nixpkgs.nixlore.dev>
References: <45527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45527#issuecomment-415616321
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45527&attempt_id=77ce74c5-9aac-4627-a1e2-6002b771ed5c)

Attempted: packer

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0glkdfl7sav009kavnx4czfz9hjb0glb-packer-1.2.5-bin
shrinking /nix/store/0glkdfl7sav009kavnx4czfz9hjb0glb-packer-1.2.5-bin/bin/packer
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/0glkdfl7sav009kavnx4czfz9hjb0glb-packer-1.2.5-bin/bin
patching script interpreter paths in /nix/store/0glkdfl7sav009kavnx4czfz9hjb0glb-packer-1.2.5-bin
checking for references to /build in /nix/store/0glkdfl7sav009kavnx4czfz9hjb0glb-packer-1.2.5-bin...
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
/nix/store/0glkdfl7sav009kavnx4czfz9hjb0glb-packer-1.2.5-bin
```
