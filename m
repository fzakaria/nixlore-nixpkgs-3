From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd,dtools,dub: 2.079.0 -> 2.079.1
Date: Thu, 24 May 2018 06:59:05 +0000
Message-ID: <41008.c391609954@nixpkgs.nixlore.dev>
In-Reply-To: <41008@nixpkgs.nixlore.dev>
References: <41008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41008#issuecomment-391609954
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41008&attempt_id=1715c6fe-53b4-42d2-a6d9-389cbdf93c2a)

Attempted: dmd, dub, dtools

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/abi2a2w6rpg0s8wf2hylzfl2vpmwb5x7-dubUnittests-1.8.1
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/abi2a2w6rpg0s8wf2hylzfl2vpmwb5x7-dubUnittests-1.8.1
checking for references to /build in /nix/store/abi2a2w6rpg0s8wf2hylzfl2vpmwb5x7-dubUnittests-1.8.1...
building '/nix/store/m4l0ba8kzjbvz3hz2wnk2d1d2n3sm6h4-dub-1.8.1.drv'...
installing
/nix/store/wjw5pmd1iml3ynhix08a35pyqycw9gny-dmd-2.079.1
/nix/store/f81aw3531mx7ih0qjb67zrv5f7shsqrq-dub-1.8.1
/nix/store/xj8cdswgmv8lhbr52bx0qcs3bya5rd2g-dtools-2.079.1
```
