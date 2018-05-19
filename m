From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linux: enable support for iGVT-g VGPU
Date: Sat, 19 May 2018 02:47:45 +0000
Message-ID: <40242.c390373136@nixpkgs.nixlore.dev>
In-Reply-To: <40242@nixpkgs.nixlore.dev>
References: <40242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40242#issuecomment-390373136
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40242&attempt_id=1a26c0d6-6b82-478d-b878-438db913f3aa)

Attempted: phodav, spice-gtk

Partial log (click to expand)
```
gzipping man pages under /nix/store/2agj7zk1qz5q1yxpy0knysxnagwhgzzc-spice-gtk-0.34/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2agj7zk1qz5q1yxpy0knysxnagwhgzzc-spice-gtk-0.34/lib  /nix/store/2agj7zk1qz5q1yxpy0knysxnagwhgzzc-spice-gtk-0.34/bin
patching script interpreter paths in /nix/store/2agj7zk1qz5q1yxpy0knysxnagwhgzzc-spice-gtk-0.34
checking for references to /build in /nix/store/2agj7zk1qz5q1yxpy0knysxnagwhgzzc-spice-gtk-0.34...
shrinking RPATHs of ELF executables and libraries in /nix/store/wx7qxymgixgx6c1v88h6xpykxc4z5xz2-spice-gtk-0.34-dev
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wx7qxymgixgx6c1v88h6xpykxc4z5xz2-spice-gtk-0.34-dev/lib
patching script interpreter paths in /nix/store/wx7qxymgixgx6c1v88h6xpykxc4z5xz2-spice-gtk-0.34-dev
checking for references to /build in /nix/store/wx7qxymgixgx6c1v88h6xpykxc4z5xz2-spice-gtk-0.34-dev...
```
