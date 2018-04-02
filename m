From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veracrypt: 1.21 -> 1.22
Date: Mon, 02 Apr 2018 14:00:07 +0000
Message-ID: <38331.c377935200@nixpkgs.nixlore.dev>
In-Reply-To: <38331@nixpkgs.nixlore.dev>
References: <38331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38331#issuecomment-377935200
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38331&attempt_id=d5dae7dc-6919-497b-b3ce-91513580ace8)

Attempted: veracrypt

Partial log (click to expand)
```
Linking veracrypt
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5djpsn7fm4gfv8vxm0snmyn00yjnjv9p-veracrypt-1.22
shrinking /nix/store/5djpsn7fm4gfv8vxm0snmyn00yjnjv9p-veracrypt-1.22/bin/veracrypt
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5djpsn7fm4gfv8vxm0snmyn00yjnjv9p-veracrypt-1.22/bin
patching script interpreter paths in /nix/store/5djpsn7fm4gfv8vxm0snmyn00yjnjv9p-veracrypt-1.22
checking for references to /build in /nix/store/5djpsn7fm4gfv8vxm0snmyn00yjnjv9p-veracrypt-1.22...
/nix/store/5djpsn7fm4gfv8vxm0snmyn00yjnjv9p-veracrypt-1.22
```
