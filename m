From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbench: init at 2.2.3
Date: Mon, 26 Nov 2018 20:59:44 +0000
Message-ID: <51081.c441795924@nixpkgs.nixlore.dev>
In-Reply-To: <51081@nixpkgs.nixlore.dev>
References: <51081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51081#issuecomment-441795924
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51081&attempt_id=dbf1d5d1-5e82-4624-baa8-ec051357f6ef)

Attempted: nbench

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2q80y2vz5m83fz0lcd0xgw89qzf0l1jv-nbench-byte-2.2.3
shrinking /nix/store/2q80y2vz5m83fz0lcd0xgw89qzf0l1jv-nbench-byte-2.2.3/bin/nbench
cannot find section .dynamic
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2q80y2vz5m83fz0lcd0xgw89qzf0l1jv-nbench-byte-2.2.3/bin
patching script interpreter paths in /nix/store/2q80y2vz5m83fz0lcd0xgw89qzf0l1jv-nbench-byte-2.2.3
checking for references to /build in /nix/store/2q80y2vz5m83fz0lcd0xgw89qzf0l1jv-nbench-byte-2.2.3...
cannot find section .dynamic
/nix/store/2q80y2vz5m83fz0lcd0xgw89qzf0l1jv-nbench-byte-2.2.3
```
