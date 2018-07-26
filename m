From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwd: 0.3 -> 0.4
Date: Thu, 26 Jul 2018 09:53:54 +0000
Message-ID: <44115.c408043732@nixpkgs.nixlore.dev>
In-Reply-To: <44115@nixpkgs.nixlore.dev>
References: <44115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44115#issuecomment-408043732
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44115&attempt_id=31fe116f-f74d-489c-aa5f-22ca4c008a15)

Attempted: iwd

Partial log (click to expand)
```
wrapping `/nix/store/dk95hk3d171dsqba2zbg6dsphdg449k2-iwd-0.4/bin/connect-network'...
shrinking RPATHs of ELF executables and libraries in /nix/store/dk95hk3d171dsqba2zbg6dsphdg449k2-iwd-0.4
shrinking /nix/store/dk95hk3d171dsqba2zbg6dsphdg449k2-iwd-0.4/libexec/iwd
shrinking /nix/store/dk95hk3d171dsqba2zbg6dsphdg449k2-iwd-0.4/bin/iwmon
shrinking /nix/store/dk95hk3d171dsqba2zbg6dsphdg449k2-iwd-0.4/bin/iwctl
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dk95hk3d171dsqba2zbg6dsphdg449k2-iwd-0.4/libexec  /nix/store/dk95hk3d171dsqba2zbg6dsphdg449k2-iwd-0.4/bin
patching script interpreter paths in /nix/store/dk95hk3d171dsqba2zbg6dsphdg449k2-iwd-0.4
checking for references to /build in /nix/store/dk95hk3d171dsqba2zbg6dsphdg449k2-iwd-0.4...
/nix/store/dk95hk3d171dsqba2zbg6dsphdg449k2-iwd-0.4
```
