From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwd: 0.4 -> 0.7
Date: Sat, 11 Aug 2018 06:49:37 +0000
Message-ID: <44890.c412255894@nixpkgs.nixlore.dev>
In-Reply-To: <44890@nixpkgs.nixlore.dev>
References: <44890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44890#issuecomment-412255894
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44890&attempt_id=dfc18dfa-4577-4419-b666-cef63e81cb1a)

Attempted: iwd

Partial log (click to expand)
```
wrapping `/nix/store/q0inpsw5nadf69j2hvxgq716vqb5sy18-iwd-0.6/bin/set-mode'...
shrinking RPATHs of ELF executables and libraries in /nix/store/q0inpsw5nadf69j2hvxgq716vqb5sy18-iwd-0.6
shrinking /nix/store/q0inpsw5nadf69j2hvxgq716vqb5sy18-iwd-0.6/libexec/iwd
shrinking /nix/store/q0inpsw5nadf69j2hvxgq716vqb5sy18-iwd-0.6/bin/iwctl
shrinking /nix/store/q0inpsw5nadf69j2hvxgq716vqb5sy18-iwd-0.6/bin/iwmon
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q0inpsw5nadf69j2hvxgq716vqb5sy18-iwd-0.6/libexec  /nix/store/q0inpsw5nadf69j2hvxgq716vqb5sy18-iwd-0.6/bin
patching script interpreter paths in /nix/store/q0inpsw5nadf69j2hvxgq716vqb5sy18-iwd-0.6
checking for references to /build in /nix/store/q0inpsw5nadf69j2hvxgq716vqb5sy18-iwd-0.6...
/nix/store/q0inpsw5nadf69j2hvxgq716vqb5sy18-iwd-0.6
```
