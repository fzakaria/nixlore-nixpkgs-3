From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cozy-audiobooks: init at 0.6.3
Date: Sun, 14 Oct 2018 00:37:24 +0000
Message-ID: <47631.c429586727@nixpkgs.nixlore.dev>
In-Reply-To: <47631@nixpkgs.nixlore.dev>
References: <47631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47631#issuecomment-429586727
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47631&attempt_id=d79b245d-43b9-4611-a85c-d4f5e47a8d2f)

Attempted: cozy

Partial log (click to expand)
```
post-installation fixup
Wrapping program /nix/store/3gsprd940yyip4rvrl7riirsiw599kv1-cozy-0.6.3/bin/cozy
Wrapping program /nix/store/3gsprd940yyip4rvrl7riirsiw599kv1-cozy-0.6.3/bin/com.github.geigi.cozy
shrinking RPATHs of ELF executables and libraries in /nix/store/3gsprd940yyip4rvrl7riirsiw599kv1-cozy-0.6.3
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3gsprd940yyip4rvrl7riirsiw599kv1-cozy-0.6.3/lib  /nix/store/3gsprd940yyip4rvrl7riirsiw599kv1-cozy-0.6.3/bin
patching script interpreter paths in /nix/store/3gsprd940yyip4rvrl7riirsiw599kv1-cozy-0.6.3
checking for references to /build in /nix/store/3gsprd940yyip4rvrl7riirsiw599kv1-cozy-0.6.3...
wrapping `/nix/store/3gsprd940yyip4rvrl7riirsiw599kv1-cozy-0.6.3/bin/.com.github.geigi.cozy-wrapped'...
/nix/store/3gsprd940yyip4rvrl7riirsiw599kv1-cozy-0.6.3
```
