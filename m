From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add dependencies of repology
Date: Sat, 26 May 2018 22:07:52 +0000
Message-ID: <41118.c392291087@nixpkgs.nixlore.dev>
In-Reply-To: <41118@nixpkgs.nixlore.dev>
References: <41118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41118#issuecomment-392291087
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41118&attempt_id=bf2f4adf-a5b3-4d91-ae74-5f78286b73f2)

Attempted: libversion

Partial log (click to expand)
```
-- Installing: /nix/store/x3vr373vbsx8lsvv8j354rpfgghf6lg3-libversion-2.6.0/bin/version_compare
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x3vr373vbsx8lsvv8j354rpfgghf6lg3-libversion-2.6.0
shrinking /nix/store/x3vr373vbsx8lsvv8j354rpfgghf6lg3-libversion-2.6.0/lib/libversion.so.0.0.0
shrinking /nix/store/x3vr373vbsx8lsvv8j354rpfgghf6lg3-libversion-2.6.0/bin/version_compare
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x3vr373vbsx8lsvv8j354rpfgghf6lg3-libversion-2.6.0/lib  /nix/store/x3vr373vbsx8lsvv8j354rpfgghf6lg3-libversion-2.6.0/bin
patching script interpreter paths in /nix/store/x3vr373vbsx8lsvv8j354rpfgghf6lg3-libversion-2.6.0
checking for references to /build in /nix/store/x3vr373vbsx8lsvv8j354rpfgghf6lg3-libversion-2.6.0...
/nix/store/x3vr373vbsx8lsvv8j354rpfgghf6lg3-libversion-2.6.0
```
