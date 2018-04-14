From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {cc,bintools}-wrapper: fix removal of unsupported hardening flags
Date: Sat, 14 Apr 2018 17:55:05 +0000
Message-ID: <38941.c381347593@nixpkgs.nixlore.dev>
In-Reply-To: <38941@nixpkgs.nixlore.dev>
References: <38941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38941#issuecomment-381347593
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38941&attempt_id=3735d6bd-f7ea-47a4-aa5c-ce8458b03dbc)

Attempted: stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.binutils

Partial log (click to expand)
```
building '/nix/store/438pbb7kw6w67hap8kqirx408sjxny3p-binutils-wrapper-2.30.drv'...
unpacking sources
patching sources
configuring
no configure script, doing nothing
installing
post-installation fixup
checking for references to /build in /nix/store/y0arp14xr8iphrrwmcngg1xp69x8wc19-binutils-wrapper-2.30...
Using dynamic linker: '/nix/store/n5dfz05iknrvqkx8jvcvs2a9wmzim4nb-bootstrap-stage0-glibc/lib/ld-linux-aarch64.so.1'
/nix/store/y0arp14xr8iphrrwmcngg1xp69x8wc19-binutils-wrapper-2.30
```
