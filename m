From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ena: 1.5.0 -> 1.5.2
Date: Tue, 27 Mar 2018 21:33:13 +0000
Message-ID: <37943.c376683021@nixpkgs.nixlore.dev>
In-Reply-To: <37943@nixpkgs.nixlore.dev>
References: <37943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37943#issuecomment-376683021
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37943&attempt_id=4602b559-cd56-42b6-b780-acde8675e575)

Attempted: linuxPackages_latest.ena

Partial log (click to expand)
```
  LD [M]  /tmp/nix-build-ena-1.5.2-4.15.13.drv-0/source/kernel/linux/ena/ena.ko
make[1]: Leaving directory '/nix/store/sw82rcpias2f6pz2znfpcs9763h8gvmc-linux-4.15.13-dev/lib/modules/4.15.13/build'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/88lxv5kwjzx27l3nq3w3c2w3zimi8lpl-ena-1.5.2-4.15.13
strip is hashed (/nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip)
stripping (with command strip and flags -S) in /nix/store/88lxv5kwjzx27l3nq3w3c2w3zimi8lpl-ena-1.5.2-4.15.13/lib
patching script interpreter paths in /nix/store/88lxv5kwjzx27l3nq3w3c2w3zimi8lpl-ena-1.5.2-4.15.13
checking for references to /tmp/nix-build-ena-1.5.2-4.15.13.drv-0 in /nix/store/88lxv5kwjzx27l3nq3w3c2w3zimi8lpl-ena-1.5.2-4.15.13...
/nix/store/88lxv5kwjzx27l3nq3w3c2w3zimi8lpl-ena-1.5.2-4.15.13
```
