From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.uranium: 3.2.1 -> 3.3.0
Date: Thu, 17 May 2018 06:48:20 +0000
Message-ID: <40633.c389762841@nixpkgs.nixlore.dev>
In-Reply-To: <40633@nixpkgs.nixlore.dev>
References: <40633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40633#issuecomment-389762841
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40633&attempt_id=aa4e8bbb-92c4-4228-82d1-1f46d91a5262)

Attempted: python36Packages.uranium

Partial log (click to expand)
```
-- Installing: /nix/store/s5bmfykrkc953i0qhfkmwj6fj1yv3i56-uranium-3.3.0/lib/uranium/plugins/ConsoleLogger/ConsoleLogger.py
-- Installing: /nix/store/s5bmfykrkc953i0qhfkmwj6fj1yv3i56-uranium-3.3.0/lib/uranium/plugins/ConsoleLogger/__init__.py
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s5bmfykrkc953i0qhfkmwj6fj1yv3i56-uranium-3.3.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s5bmfykrkc953i0qhfkmwj6fj1yv3i56-uranium-3.3.0/lib
patching script interpreter paths in /nix/store/s5bmfykrkc953i0qhfkmwj6fj1yv3i56-uranium-3.3.0
checking for references to /build in /nix/store/s5bmfykrkc953i0qhfkmwj6fj1yv3i56-uranium-3.3.0...
postPatchMkspecs
```
