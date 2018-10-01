From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustPackage now installs binaries to bin and libraries to lib
Date: Mon, 01 Oct 2018 23:36:27 +0000
Message-ID: <47556.c426098502@nixpkgs.nixlore.dev>
In-Reply-To: <47556@nixpkgs.nixlore.dev>
References: <47556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47556#issuecomment-426098502
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47556&attempt_id=59250294-1777-4dba-abb3-3089680b4a6f)

Attempted: fd

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/pbwwr1g1ic714jdpchsf3dyz5lb9hg5p-fd-7.1.0/man to /nix/store/pbwwr1g1ic714jdpchsf3dyz5lb9hg5p-fd-7.1.0/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/pbwwr1g1ic714jdpchsf3dyz5lb9hg5p-fd-7.1.0
shrinking /nix/store/pbwwr1g1ic714jdpchsf3dyz5lb9hg5p-fd-7.1.0/bin/fd
gzipping man pages under /nix/store/pbwwr1g1ic714jdpchsf3dyz5lb9hg5p-fd-7.1.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pbwwr1g1ic714jdpchsf3dyz5lb9hg5p-fd-7.1.0/bin
patching script interpreter paths in /nix/store/pbwwr1g1ic714jdpchsf3dyz5lb9hg5p-fd-7.1.0
checking for references to /build in /nix/store/pbwwr1g1ic714jdpchsf3dyz5lb9hg5p-fd-7.1.0...
/nix/store/pbwwr1g1ic714jdpchsf3dyz5lb9hg5p-fd-7.1.0
```
