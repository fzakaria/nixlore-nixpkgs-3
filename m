From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quakespasm, vkquake: enable userdirs support
Date: Sat, 14 Apr 2018 21:04:14 +0000
Message-ID: <38950.c381360450@nixpkgs.nixlore.dev>
In-Reply-To: <38950@nixpkgs.nixlore.dev>
References: <38950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38950#issuecomment-381360450
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38950&attempt_id=6d9a28be-ccc3-4ea8-95b5-4eb32850104b)

Attempted: quakespasm, vkquake

Partial log (click to expand)
```
install /build/source/Quake/vkquake /nix/store/rk1ldrjrlbq272lq1d6q0lxj4zxmrzq5-vkquake-0.97.3/bin/vkquake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rk1ldrjrlbq272lq1d6q0lxj4zxmrzq5-vkquake-0.97.3
shrinking /nix/store/rk1ldrjrlbq272lq1d6q0lxj4zxmrzq5-vkquake-0.97.3/bin/vkquake
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rk1ldrjrlbq272lq1d6q0lxj4zxmrzq5-vkquake-0.97.3/bin
patching script interpreter paths in /nix/store/rk1ldrjrlbq272lq1d6q0lxj4zxmrzq5-vkquake-0.97.3
checking for references to /build in /nix/store/rk1ldrjrlbq272lq1d6q0lxj4zxmrzq5-vkquake-0.97.3...
/nix/store/flaznbdkx4mqcbcksvkpwsshvshyl82z-quakespasm-0.92.1
/nix/store/rk1ldrjrlbq272lq1d6q0lxj4zxmrzq5-vkquake-0.97.3
```
