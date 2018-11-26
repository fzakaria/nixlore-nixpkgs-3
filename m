From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gauge: 1.0.2 -> 1.0.3
Date: Mon, 26 Nov 2018 21:37:58 +0000
Message-ID: <51068.c441808480@nixpkgs.nixlore.dev>
In-Reply-To: <51068@nixpkgs.nixlore.dev>
References: <51068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51068#issuecomment-441808480
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51068&attempt_id=1725a54e-b39c-4cf5-a8b8-ee6741d88c2f)

Attempted: gauge

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3mxds45gblkpi9xfr1y82l9g7yw9cihs-gauge-1.0.3-bin
shrinking /nix/store/3mxds45gblkpi9xfr1y82l9g7yw9cihs-gauge-1.0.3-bin/bin/gauge
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3mxds45gblkpi9xfr1y82l9g7yw9cihs-gauge-1.0.3-bin/bin
patching script interpreter paths in /nix/store/3mxds45gblkpi9xfr1y82l9g7yw9cihs-gauge-1.0.3-bin
checking for references to /build in /nix/store/3mxds45gblkpi9xfr1y82l9g7yw9cihs-gauge-1.0.3-bin...
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
/nix/store/3mxds45gblkpi9xfr1y82l9g7yw9cihs-gauge-1.0.3-bin
```
