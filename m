From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boohu: 0.10 -> 0.11
Date: Thu, 29 Nov 2018 01:38:16 +0000
Message-ID: <51188.c442672993@nixpkgs.nixlore.dev>
In-Reply-To: <51188@nixpkgs.nixlore.dev>
References: <51188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51188#issuecomment-442672993
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51188&attempt_id=05993536-2106-42bb-bb96-685d971defe0)

Attempted: boohu

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/n3hd98hjwad1dhdpnps147yf8g63svbm-boohu-0.11.0-bin
shrinking /nix/store/n3hd98hjwad1dhdpnps147yf8g63svbm-boohu-0.11.0-bin/bin/boohu
cannot find section .dynamic
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n3hd98hjwad1dhdpnps147yf8g63svbm-boohu-0.11.0-bin/bin
patching script interpreter paths in /nix/store/n3hd98hjwad1dhdpnps147yf8g63svbm-boohu-0.11.0-bin
checking for references to /build in /nix/store/n3hd98hjwad1dhdpnps147yf8g63svbm-boohu-0.11.0-bin...
cannot find section .dynamic
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
/nix/store/n3hd98hjwad1dhdpnps147yf8g63svbm-boohu-0.11.0-bin
```
