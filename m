From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] FIL-plugins: init at 0.3.0
Date: Mon, 08 Oct 2018 18:45:57 +0000
Message-ID: <47889.c427940265@nixpkgs.nixlore.dev>
In-Reply-To: <47889@nixpkgs.nixlore.dev>
References: <47889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47889#issuecomment-427940265
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47889&attempt_id=6fa82c9b-3817-4c1a-96e7-926a63a29ce8)

Attempted: FIL-plugins

Partial log (click to expand)
```
install flags: SHELL=/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash install
cp  *.so /nix/store/9lvww2514fc9nzli1qhkhlpf9x4df906-FIL-plugins-0.3.0/lib/ladspa
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9lvww2514fc9nzli1qhkhlpf9x4df906-FIL-plugins-0.3.0
shrinking /nix/store/9lvww2514fc9nzli1qhkhlpf9x4df906-FIL-plugins-0.3.0/lib/ladspa/filters.so
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9lvww2514fc9nzli1qhkhlpf9x4df906-FIL-plugins-0.3.0/lib
patching script interpreter paths in /nix/store/9lvww2514fc9nzli1qhkhlpf9x4df906-FIL-plugins-0.3.0
checking for references to /build in /nix/store/9lvww2514fc9nzli1qhkhlpf9x4df906-FIL-plugins-0.3.0...
/nix/store/9lvww2514fc9nzli1qhkhlpf9x4df906-FIL-plugins-0.3.0
```
