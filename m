From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quaternion: 0.0.9.2 -> 0.0.9.3
Date: Mon, 29 Oct 2018 11:00:40 +0000
Message-ID: <49318.c433869536@nixpkgs.nixlore.dev>
In-Reply-To: <49318@nixpkgs.nixlore.dev>
References: <49318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49318#issuecomment-433869536
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49318&attempt_id=379c1198-603d-4bea-bcb8-d9b9c9c8db6f)

Attempted: quaternion

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zcym9hymp277hqagv7siwzx92734vbdb-quaternion-0.0.9.3
shrinking /nix/store/zcym9hymp277hqagv7siwzx92734vbdb-quaternion-0.0.9.3/bin/quaternion
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zcym9hymp277hqagv7siwzx92734vbdb-quaternion-0.0.9.3/bin
patching script interpreter paths in /nix/store/zcym9hymp277hqagv7siwzx92734vbdb-quaternion-0.0.9.3
checking for references to /build in /nix/store/zcym9hymp277hqagv7siwzx92734vbdb-quaternion-0.0.9.3...
postPatchMkspecs
postPatchMkspecs
/nix/store/zcym9hymp277hqagv7siwzx92734vbdb-quaternion-0.0.9.3
```
