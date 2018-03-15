From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtv: 1.21.0 -> 1.22.1
Date: Thu, 15 Mar 2018 12:40:33 +0000
Message-ID: <37098.c373362255@nixpkgs.nixlore.dev>
In-Reply-To: <37098@nixpkgs.nixlore.dev>
References: <37098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37098#issuecomment-373362255
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37098&attempt_id=4aff7663-2e86-40c0-8c33-d1b93f7c9775)

Attempted: rtv

Partial log (click to expand)
```
/tmp/nix-build-rtv-1.22.1.drv-0/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mpyc1z74lsma9vfc4b04glvvyfs0l40j-rtv-1.22.1
gzipping man pages under /nix/store/mpyc1z74lsma9vfc4b04glvvyfs0l40j-rtv-1.22.1/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mpyc1z74lsma9vfc4b04glvvyfs0l40j-rtv-1.22.1/lib  /nix/store/mpyc1z74lsma9vfc4b04glvvyfs0l40j-rtv-1.22.1/bin 
patching script interpreter paths in /nix/store/mpyc1z74lsma9vfc4b04glvvyfs0l40j-rtv-1.22.1
checking for references to /tmp/nix-build-rtv-1.22.1.drv-0 in /nix/store/mpyc1z74lsma9vfc4b04glvvyfs0l40j-rtv-1.22.1...
wrapping `/nix/store/mpyc1z74lsma9vfc4b04glvvyfs0l40j-rtv-1.22.1/bin/rtv'...
/nix/store/mpyc1z74lsma9vfc4b04glvvyfs0l40j-rtv-1.22.1
```
