From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quaternion: Darwin support, fix dependencies and installed outputs
Date: Sat, 18 Aug 2018 18:20:27 +0000
Message-ID: <45300.c414077124@nixpkgs.nixlore.dev>
In-Reply-To: <45300@nixpkgs.nixlore.dev>
References: <45300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45300#issuecomment-414077124
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45300&attempt_id=64536f92-ca53-4a9a-9f4a-599d10e333c5)

Attempted: quaternion

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/afc0n74h24964gcilvz8rb4y3f9p7iya-quaternion-0.0.9.2
shrinking /nix/store/afc0n74h24964gcilvz8rb4y3f9p7iya-quaternion-0.0.9.2/bin/quaternion
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/afc0n74h24964gcilvz8rb4y3f9p7iya-quaternion-0.0.9.2/bin
patching script interpreter paths in /nix/store/afc0n74h24964gcilvz8rb4y3f9p7iya-quaternion-0.0.9.2
checking for references to /build in /nix/store/afc0n74h24964gcilvz8rb4y3f9p7iya-quaternion-0.0.9.2...
postPatchMkspecs
postPatchMkspecs
/nix/store/afc0n74h24964gcilvz8rb4y3f9p7iya-quaternion-0.0.9.2
```
