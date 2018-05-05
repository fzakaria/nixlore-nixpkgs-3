From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-pin: 0.2.2 -> 0.3.0
Date: Sat, 05 May 2018 15:09:49 +0000
Message-ID: <40003.c386812089@nixpkgs.nixlore.dev>
In-Reply-To: <40003@nixpkgs.nixlore.dev>
References: <40003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40003#issuecomment-386812089
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40003&attempt_id=8116b9c7-519e-4633-a0be-fad402907e0b)

Attempted: nix-pin

Partial log (click to expand)
```
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vn8mknmsw5i6d9zigxrwlg5hfszvdwhk-nix-pin-0.3.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vn8mknmsw5i6d9zigxrwlg5hfszvdwhk-nix-pin-0.3.0/bin
patching script interpreter paths in /nix/store/vn8mknmsw5i6d9zigxrwlg5hfszvdwhk-nix-pin-0.3.0
/nix/store/vn8mknmsw5i6d9zigxrwlg5hfszvdwhk-nix-pin-0.3.0/bin/.nix-pin-wrapped: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/bin/python3"
checking for references to /build in /nix/store/vn8mknmsw5i6d9zigxrwlg5hfszvdwhk-nix-pin-0.3.0...
/nix/store/vn8mknmsw5i6d9zigxrwlg5hfszvdwhk-nix-pin-0.3.0
```
