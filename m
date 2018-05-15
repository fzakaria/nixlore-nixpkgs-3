From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] thin-provisioning-tools: 0.7.5 -> 0.7.6, fix w/musl, enable parallel
Date: Tue, 15 May 2018 19:19:17 +0000
Message-ID: <40559.c389282544@nixpkgs.nixlore.dev>
In-Reply-To: <40559@nixpkgs.nixlore.dev>
References: <40559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40559#issuecomment-389282544
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40559&attempt_id=ebbc8c2b-2805-45c5-a2b6-78ea885b1d33)

Attempted: thin-provisioning-tools

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fl3633lrf4lpczjfkp7435n66w043wm4-thin-provisioning-tools-0.7.6
shrinking /nix/store/fl3633lrf4lpczjfkp7435n66w043wm4-thin-provisioning-tools-0.7.6/sbin/pdata_tools
gzipping man pages under /nix/store/fl3633lrf4lpczjfkp7435n66w043wm4-thin-provisioning-tools-0.7.6/share/man/
strip is /nix/store/mgyvr3kil9qv0mywikpi0dbli061bpg4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fl3633lrf4lpczjfkp7435n66w043wm4-thin-provisioning-tools-0.7.6/sbin
patching script interpreter paths in /nix/store/fl3633lrf4lpczjfkp7435n66w043wm4-thin-provisioning-tools-0.7.6
checking for references to /build in /nix/store/fl3633lrf4lpczjfkp7435n66w043wm4-thin-provisioning-tools-0.7.6...
moving /nix/store/fl3633lrf4lpczjfkp7435n66w043wm4-thin-provisioning-tools-0.7.6/sbin/* to /nix/store/fl3633lrf4lpczjfkp7435n66w043wm4-thin-provisioning-tools-0.7.6/bin
/nix/store/fl3633lrf4lpczjfkp7435n66w043wm4-thin-provisioning-tools-0.7.6
```
