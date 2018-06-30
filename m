From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwd: 0.2 -> 0.3
Date: Sat, 30 Jun 2018 13:00:38 +0000
Message-ID: <42816.c401539792@nixpkgs.nixlore.dev>
In-Reply-To: <42816@nixpkgs.nixlore.dev>
References: <42816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42816#issuecomment-401539792
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42816&attempt_id=b23c7bda-d084-499e-8b32-35fd96f37334)

Attempted: iwd

Partial log (click to expand)
```
wrapping `/nix/store/0dws832fjqfy82xrglsghbhxd3nq5fgz-iwd-0.3/bin/wps-push-button'...
shrinking RPATHs of ELF executables and libraries in /nix/store/0dws832fjqfy82xrglsghbhxd3nq5fgz-iwd-0.3
shrinking /nix/store/0dws832fjqfy82xrglsghbhxd3nq5fgz-iwd-0.3/bin/iwctl
shrinking /nix/store/0dws832fjqfy82xrglsghbhxd3nq5fgz-iwd-0.3/bin/iwmon
shrinking /nix/store/0dws832fjqfy82xrglsghbhxd3nq5fgz-iwd-0.3/libexec/iwd
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0dws832fjqfy82xrglsghbhxd3nq5fgz-iwd-0.3/libexec  /nix/store/0dws832fjqfy82xrglsghbhxd3nq5fgz-iwd-0.3/bin
patching script interpreter paths in /nix/store/0dws832fjqfy82xrglsghbhxd3nq5fgz-iwd-0.3
checking for references to /build in /nix/store/0dws832fjqfy82xrglsghbhxd3nq5fgz-iwd-0.3...
/nix/store/0dws832fjqfy82xrglsghbhxd3nq5fgz-iwd-0.3
```
