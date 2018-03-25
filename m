From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glew: 2.0.0 -> 2.1.0
Date: Sun, 25 Mar 2018 21:22:10 +0000
Message-ID: <37796.c376004595@nixpkgs.nixlore.dev>
In-Reply-To: <37796@nixpkgs.nixlore.dev>
References: <37796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37796#issuecomment-376004595
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37796&attempt_id=002961b5-0f06-45f3-bac6-99b8a658cff8)

Attempted: glew

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/kbx5zvi9wyy0pgfxlmbmxlxzivpmlgpa-glew-2.1.0-dev
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kbx5zvi9wyy0pgfxlmbmxlxzivpmlgpa-glew-2.1.0-dev/lib
patching script interpreter paths in /nix/store/kbx5zvi9wyy0pgfxlmbmxlxzivpmlgpa-glew-2.1.0-dev
checking for references to /build in /nix/store/kbx5zvi9wyy0pgfxlmbmxlxzivpmlgpa-glew-2.1.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/xpbkpnmky6qs0mlrl8m1rsgm85fkiiin-glew-2.1.0-doc
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/xpbkpnmky6qs0mlrl8m1rsgm85fkiiin-glew-2.1.0-doc
checking for references to /build in /nix/store/xpbkpnmky6qs0mlrl8m1rsgm85fkiiin-glew-2.1.0-doc...
/nix/store/j9yyln1crx8cli5gn4w777x3vi6k8bv5-glew-2.1.0-bin
```
