From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radare2-cutter: 1.1 -> 1.3
Date: Thu, 12 Apr 2018 22:31:08 +0000
Message-ID: <38877.c380964158@nixpkgs.nixlore.dev>
In-Reply-To: <38877@nixpkgs.nixlore.dev>
References: <38877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38877#issuecomment-380964158
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38877&attempt_id=a2474a0a-072c-4247-bc61-7457135f3769)

Attempted: radare2, radare2-cutter

Partial log (click to expand)
```
shrinking /nix/store/xj82vpqgl10v5pdlqlfh76dc1wi8jw2w-radare2-cutter-1.3/bin/Cutter
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xj82vpqgl10v5pdlqlfh76dc1wi8jw2w-radare2-cutter-1.3/bin
patching script interpreter paths in /nix/store/xj82vpqgl10v5pdlqlfh76dc1wi8jw2w-radare2-cutter-1.3
checking for references to /tmp/nix-build-radare2-cutter-1.3.drv-0 in /nix/store/xj82vpqgl10v5pdlqlfh76dc1wi8jw2w-radare2-cutter-1.3...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/pa0x6fich1wb1cqf2dd2p9965yc80fqn-radare2-2.5.0
/nix/store/xj82vpqgl10v5pdlqlfh76dc1wi8jw2w-radare2-cutter-1.3
```
