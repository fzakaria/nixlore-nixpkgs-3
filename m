From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binutils: use shared libs
Date: Tue, 04 Sep 2018 21:20:45 +0000
Message-ID: <46056.c418522002@nixpkgs.nixlore.dev>
In-Reply-To: <46056@nixpkgs.nixlore.dev>
References: <46056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46056#issuecomment-418522002
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46056&attempt_id=d8f06312-e3d2-41e7-a9bb-3c87a7b4e46b)

Attempted: binutils

Partial log (click to expand)
```
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/384y8p4y58iljrhksv495m53vwg42dp3-binutils-wrapper-2.30
checking for references to /build in /nix/store/384y8p4y58iljrhksv495m53vwg42dp3-binutils-wrapper-2.30...
Using dynamic linker: '/nix/store/2cx8in8awx0ga4f5236qpn5fy7qv910y-glibc-2.27/lib/ld-linux-aarch64.so.1'
/nix/store/384y8p4y58iljrhksv495m53vwg42dp3-binutils-wrapper-2.30
```
