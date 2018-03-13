From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsemanage: fix build w/gcc7
Date: Tue, 13 Mar 2018 22:05:54 +0000
Message-ID: <36936.c372834850@nixpkgs.nixlore.dev>
In-Reply-To: <36936@nixpkgs.nixlore.dev>
References: <36936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36936#issuecomment-372834850
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36936&attempt_id=5140efd9-d900-4ecf-ab2e-d3dab4e4213d)

Attempted: libsemanage

Partial log (click to expand)
```
install -m 755 semanage_migrate_store /nix/store/b9rank90v4sin7whhpcjgfff4yqqc1f5-libsemanage-2.4/libexec/selinux/
make[1]: Leaving directory '/build/libsemanage-2.4/utils'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b9rank90v4sin7whhpcjgfff4yqqc1f5-libsemanage-2.4
shrinking /nix/store/b9rank90v4sin7whhpcjgfff4yqqc1f5-libsemanage-2.4/lib/libsemanage.so.1
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/b9rank90v4sin7whhpcjgfff4yqqc1f5-libsemanage-2.4/lib  /nix/store/b9rank90v4sin7whhpcjgfff4yqqc1f5-libsemanage-2.4/libexec
patching script interpreter paths in /nix/store/b9rank90v4sin7whhpcjgfff4yqqc1f5-libsemanage-2.4
checking for references to /build in /nix/store/b9rank90v4sin7whhpcjgfff4yqqc1f5-libsemanage-2.4...
/nix/store/b9rank90v4sin7whhpcjgfff4yqqc1f5-libsemanage-2.4
```
