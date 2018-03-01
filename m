From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Parity: ethereum client
Date: Thu, 01 Mar 2018 09:30:43 +0000
Message-ID: <35263.c369532634@nixpkgs.nixlore.dev>
In-Reply-To: <35263@nixpkgs.nixlore.dev>
References: <35263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35263#issuecomment-369532634
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35263&attempt_id=6a0058f2-80a6-4ac7-9517-85dbd83adb4c)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q30yb0il8x4q7lpjfpgq485gdgynjjfk-parity-1.8.10
shrinking /nix/store/q30yb0il8x4q7lpjfpgq485gdgynjjfk-parity-1.8.10/bin/parity
shrinking /nix/store/q30yb0il8x4q7lpjfpgq485gdgynjjfk-parity-1.8.10/bin/librlp_derive.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/q30yb0il8x4q7lpjfpgq485gdgynjjfk-parity-1.8.10/bin 
patching script interpreter paths in /nix/store/q30yb0il8x4q7lpjfpgq485gdgynjjfk-parity-1.8.10
checking for references to /tmp/nix-build-parity-1.8.10.drv-0 in /nix/store/q30yb0il8x4q7lpjfpgq485gdgynjjfk-parity-1.8.10...
/nix/store/q30yb0il8x4q7lpjfpgq485gdgynjjfk-parity-1.8.10
/nix/store/kf8ijfhaca84prc3907h2fhwmjy5hm46-parity-1.9.3
```
