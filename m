From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openafs_1_8: Init at 1.8.0 (was: openafs: 1.6.22.3 -> 1.8.0)
Date: Wed, 13 Jun 2018 17:04:07 +0000
Message-ID: <41889.c397012810@nixpkgs.nixlore.dev>
In-Reply-To: <41889@nixpkgs.nixlore.dev>
References: <41889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41889#issuecomment-397012810
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41889&attempt_id=075dba1e-a39a-43e3-94f5-ced247f5a853)

Attempted: linuxPackages.openafs

Partial log (click to expand)
```
make[2]: Leaving directory '/build/openafs-1.8.0'
make[1]: Leaving directory '/build/openafs-1.8.0'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wrldnqjfx7va11pwfj1vk7vzxzwavsjl-openafs-1.8.0-4.14.49
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wrldnqjfx7va11pwfj1vk7vzxzwavsjl-openafs-1.8.0-4.14.49/lib
patching script interpreter paths in /nix/store/wrldnqjfx7va11pwfj1vk7vzxzwavsjl-openafs-1.8.0-4.14.49
checking for references to /build in /nix/store/wrldnqjfx7va11pwfj1vk7vzxzwavsjl-openafs-1.8.0-4.14.49...
/nix/store/wrldnqjfx7va11pwfj1vk7vzxzwavsjl-openafs-1.8.0-4.14.49
```
