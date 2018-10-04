From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwd: 0.8 -> 0.9
Date: Thu, 04 Oct 2018 19:12:26 +0000
Message-ID: <47882.c427136326@nixpkgs.nixlore.dev>
In-Reply-To: <47882@nixpkgs.nixlore.dev>
References: <47882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47882#issuecomment-427136326
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47882&attempt_id=832a2603-8e95-4565-a81e-b7b7efb202b1)

Attempted: iwd

Partial log (click to expand)
```
wrapping `/nix/store/3ynm34azimrbrp7jp34kb0yjbnwgkyph-iwd-0.9/bin/connect-network'...
shrinking RPATHs of ELF executables and libraries in /nix/store/3ynm34azimrbrp7jp34kb0yjbnwgkyph-iwd-0.9
shrinking /nix/store/3ynm34azimrbrp7jp34kb0yjbnwgkyph-iwd-0.9/libexec/iwd
shrinking /nix/store/3ynm34azimrbrp7jp34kb0yjbnwgkyph-iwd-0.9/bin/iwctl
shrinking /nix/store/3ynm34azimrbrp7jp34kb0yjbnwgkyph-iwd-0.9/bin/iwmon
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3ynm34azimrbrp7jp34kb0yjbnwgkyph-iwd-0.9/lib  /nix/store/3ynm34azimrbrp7jp34kb0yjbnwgkyph-iwd-0.9/libexec  /nix/store/3ynm34azimrbrp7jp34kb0yjbnwgkyph-iwd-0.9/bin
patching script interpreter paths in /nix/store/3ynm34azimrbrp7jp34kb0yjbnwgkyph-iwd-0.9
checking for references to /build in /nix/store/3ynm34azimrbrp7jp34kb0yjbnwgkyph-iwd-0.9...
/nix/store/3ynm34azimrbrp7jp34kb0yjbnwgkyph-iwd-0.9
```
