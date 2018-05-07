From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dash: 0.5.9.1 -> 0.5.10
Date: Mon, 07 May 2018 11:45:22 +0000
Message-ID: <40111.c387039722@nixpkgs.nixlore.dev>
In-Reply-To: <40111@nixpkgs.nixlore.dev>
References: <40111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40111#issuecomment-387039722
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40111&attempt_id=f077dfdb-a770-4029-9333-43396c78230a)

Attempted: dash

Partial log (click to expand)
```
make[1]: Leaving directory '/build/dash-0.5.10'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v2s1n066qwrr8srb7nchnhy7dlpwz248-dash-0.5.10
shrinking /nix/store/v2s1n066qwrr8srb7nchnhy7dlpwz248-dash-0.5.10/bin/dash
gzipping man pages under /nix/store/v2s1n066qwrr8srb7nchnhy7dlpwz248-dash-0.5.10/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v2s1n066qwrr8srb7nchnhy7dlpwz248-dash-0.5.10/bin
patching script interpreter paths in /nix/store/v2s1n066qwrr8srb7nchnhy7dlpwz248-dash-0.5.10
checking for references to /build in /nix/store/v2s1n066qwrr8srb7nchnhy7dlpwz248-dash-0.5.10...
/nix/store/v2s1n066qwrr8srb7nchnhy7dlpwz248-dash-0.5.10
```
