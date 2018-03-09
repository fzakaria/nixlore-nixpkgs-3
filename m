From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picat: 1.9-4 -> 2.3
Date: Fri, 09 Mar 2018 16:42:00 +0000
Message-ID: <36662.c371867397@nixpkgs.nixlore.dev>
In-Reply-To: <36662@nixpkgs.nixlore.dev>
References: <36662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36662#issuecomment-371867397
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36662&attempt_id=8127559f-efc3-4e35-a526-f87775e3797f)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-picat-2.3.drv-0/Picat/emu/glpk'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h0h3a0dk1zarzilxh7v60wz3xfkrz8gh-picat-2.3
shrinking /nix/store/h0h3a0dk1zarzilxh7v60wz3xfkrz8gh-picat-2.3/bin/picat
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/h0h3a0dk1zarzilxh7v60wz3xfkrz8gh-picat-2.3/bin 
patching script interpreter paths in /nix/store/h0h3a0dk1zarzilxh7v60wz3xfkrz8gh-picat-2.3
checking for references to /tmp/nix-build-picat-2.3.drv-0 in /nix/store/h0h3a0dk1zarzilxh7v60wz3xfkrz8gh-picat-2.3...
/nix/store/h0h3a0dk1zarzilxh7v60wz3xfkrz8gh-picat-2.3
```
