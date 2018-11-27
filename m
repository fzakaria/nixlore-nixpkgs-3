From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkmanager: 1.12.2 -> 1.14.4
Date: Tue, 27 Nov 2018 18:46:49 +0000
Message-ID: <51122.c442172049@nixpkgs.nixlore.dev>
In-Reply-To: <51122@nixpkgs.nixlore.dev>
References: <51122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51122#issuecomment-442172049
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51122&attempt_id=e665ad1e-145b-46c3-8d01-731b93661371)

Attempted: networkmanager

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/j1n62r2a449c7bir99361zf0minv08vs-libsoup-2.62.2/lib
patching script interpreter paths in /nix/store/j1n62r2a449c7bir99361zf0minv08vs-libsoup-2.62.2
checking for references to /build/ in /nix/store/j1n62r2a449c7bir99361zf0minv08vs-libsoup-2.62.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/8z9xdhiabcn3l028xllsa1vg9hi43gh1-libsoup-2.62.2-dev
strip is /nix/store/8ka8xfsc330vavalzkpsl2war3hfavb4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8z9xdhiabcn3l028xllsa1vg9hi43gh1-libsoup-2.62.2-dev/lib
patching script interpreter paths in /nix/store/8z9xdhiabcn3l028xllsa1vg9hi43gh1-libsoup-2.62.2-dev
checking for references to /build/ in /nix/store/8z9xdhiabcn3l028xllsa1vg9hi43gh1-libsoup-2.62.2-dev...
cannot build derivation '/nix/store/vr84m636358yn9lmhk51km3kg9wq620r-network-manager-1.12.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/vr84m636358yn9lmhk51km3kg9wq620r-network-manager-1.12.4.drv' failed
```
