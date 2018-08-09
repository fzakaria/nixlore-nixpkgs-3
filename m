From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcloud: 1.5.0 -> 1.6.0
Date: Thu, 09 Aug 2018 22:13:12 +0000
Message-ID: <44845.c411914820@nixpkgs.nixlore.dev>
In-Reply-To: <44845@nixpkgs.nixlore.dev>
References: <44845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44845#issuecomment-411914820
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44845&attempt_id=74d6140f-63c0-4a62-8336-455289acb8f0)

Attempted: hcloud

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bz4pjavzr0z9l23dpy4cfv8rxd0rl4xz-hcloud-1.6.0-bin
shrinking /nix/store/bz4pjavzr0z9l23dpy4cfv8rxd0rl4xz-hcloud-1.6.0-bin/bin/hcloud
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bz4pjavzr0z9l23dpy4cfv8rxd0rl4xz-hcloud-1.6.0-bin/bin
patching script interpreter paths in /nix/store/bz4pjavzr0z9l23dpy4cfv8rxd0rl4xz-hcloud-1.6.0-bin
checking for references to /build in /nix/store/bz4pjavzr0z9l23dpy4cfv8rxd0rl4xz-hcloud-1.6.0-bin...
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
/nix/store/bz4pjavzr0z9l23dpy4cfv8rxd0rl4xz-hcloud-1.6.0-bin
```
