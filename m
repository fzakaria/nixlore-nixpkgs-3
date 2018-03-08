From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadvisor: 0.28.3 -> 0.29.1
Date: Thu, 08 Mar 2018 15:41:39 +0000
Message-ID: <36481.c371525626@nixpkgs.nixlore.dev>
In-Reply-To: <36481@nixpkgs.nixlore.dev>
References: <36481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36481#issuecomment-371525626
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36481&attempt_id=420ad1f0-1fa1-46f8-baa5-f87f01f7ea99)

Partial log (click to expand)
```
github.com/google/cadvisor
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l93i1ya2km0jbxc3rqwm847h5sfy0g9c-cadvisor-0.29.1
shrinking /nix/store/l93i1ya2km0jbxc3rqwm847h5sfy0g9c-cadvisor-0.29.1/bin/cadvisor
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l93i1ya2km0jbxc3rqwm847h5sfy0g9c-cadvisor-0.29.1/bin
patching script interpreter paths in /nix/store/l93i1ya2km0jbxc3rqwm847h5sfy0g9c-cadvisor-0.29.1
checking for references to /build in /nix/store/l93i1ya2km0jbxc3rqwm847h5sfy0g9c-cadvisor-0.29.1...
/nix/store/l93i1ya2km0jbxc3rqwm847h5sfy0g9c-cadvisor-0.29.1
```
