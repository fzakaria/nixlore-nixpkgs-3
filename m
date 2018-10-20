From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flatbuffers: 1.8.0 -> 1.10.0
Date: Sat, 20 Oct 2018 13:30:43 +0000
Message-ID: <48521.c431582320@nixpkgs.nixlore.dev>
In-Reply-To: <48521@nixpkgs.nixlore.dev>
References: <48521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48521#issuecomment-431582320
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48521&attempt_id=4c927994-41aa-4caa-b963-d4ccb993cce2)

Attempted: flatbuffers

Partial log (click to expand)
```
-- Installing: /nix/store/f84zzdmh2fa9zn2i65dgj1n48i6a48vx-flatbuffers-1.10.0/lib/cmake/flatbuffers/FlatcTargets.cmake
-- Installing: /nix/store/f84zzdmh2fa9zn2i65dgj1n48i6a48vx-flatbuffers-1.10.0/lib/cmake/flatbuffers/FlatcTargets-release.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f84zzdmh2fa9zn2i65dgj1n48i6a48vx-flatbuffers-1.10.0
shrinking /nix/store/f84zzdmh2fa9zn2i65dgj1n48i6a48vx-flatbuffers-1.10.0/bin/flatc
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f84zzdmh2fa9zn2i65dgj1n48i6a48vx-flatbuffers-1.10.0/lib  /nix/store/f84zzdmh2fa9zn2i65dgj1n48i6a48vx-flatbuffers-1.10.0/bin
patching script interpreter paths in /nix/store/f84zzdmh2fa9zn2i65dgj1n48i6a48vx-flatbuffers-1.10.0
checking for references to /build in /nix/store/f84zzdmh2fa9zn2i65dgj1n48i6a48vx-flatbuffers-1.10.0...
/nix/store/f84zzdmh2fa9zn2i65dgj1n48i6a48vx-flatbuffers-1.10.0
```
