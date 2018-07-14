From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bubblewrap: 0.2.1 -> 0.3.0
Date: Sat, 14 Jul 2018 08:05:07 +0000
Message-ID: <43480.c405007342@nixpkgs.nixlore.dev>
In-Reply-To: <43480@nixpkgs.nixlore.dev>
References: <43480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43480#issuecomment-405007342
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43480&attempt_id=3f6aa6b0-0e11-4916-9a3e-3118add0fc6b)

Attempted: flatpak

Partial log (click to expand)
```
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/q0hv58n54chs88ng1gv2925jcimza6qw-flatpak-0.99.2-doc
checking for references to /build in /nix/store/q0hv58n54chs88ng1gv2925jcimza6qw-flatpak-0.99.2-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/1r0idi9s8zr6l5i1vbi0nvx3mbb6zwbq-flatpak-0.99.2-installedTests
shrinking /nix/store/1r0idi9s8zr6l5i1vbi0nvx3mbb6zwbq-flatpak-0.99.2-installedTests/libexec/installed-tests/flatpak/testlibrary
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1r0idi9s8zr6l5i1vbi0nvx3mbb6zwbq-flatpak-0.99.2-installedTests/libexec
patching script interpreter paths in /nix/store/1r0idi9s8zr6l5i1vbi0nvx3mbb6zwbq-flatpak-0.99.2-installedTests
checking for references to /build in /nix/store/1r0idi9s8zr6l5i1vbi0nvx3mbb6zwbq-flatpak-0.99.2-installedTests...
/nix/store/ps4pbkm8yz60y7zg1aw1f63yd99q0dvp-flatpak-0.99.2
```
