From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: fix build with qt 5.11
Date: Sun, 24 Jun 2018 17:53:40 +0000
Message-ID: <42381.c399774642@nixpkgs.nixlore.dev>
In-Reply-To: <42381@nixpkgs.nixlore.dev>
References: <42381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42381#issuecomment-399774642
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42381&attempt_id=4bf3c95c-5c46-4c57-a419-489aa1ba0bb3)

Attempted: keepassxc

Partial log (click to expand)
```
shrinking /nix/store/98gxl8sw1y9vqi6cjr0jnb0j72yq9c1k-keepassxc-2.3.3/bin/keepassxc-cli
shrinking /nix/store/98gxl8sw1y9vqi6cjr0jnb0j72yq9c1k-keepassxc-2.3.3/bin/keepassxc-proxy
shrinking /nix/store/98gxl8sw1y9vqi6cjr0jnb0j72yq9c1k-keepassxc-2.3.3/bin/keepassxc
gzipping man pages under /nix/store/98gxl8sw1y9vqi6cjr0jnb0j72yq9c1k-keepassxc-2.3.3/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/98gxl8sw1y9vqi6cjr0jnb0j72yq9c1k-keepassxc-2.3.3/lib  /nix/store/98gxl8sw1y9vqi6cjr0jnb0j72yq9c1k-keepassxc-2.3.3/bin
patching script interpreter paths in /nix/store/98gxl8sw1y9vqi6cjr0jnb0j72yq9c1k-keepassxc-2.3.3
checking for references to /build in /nix/store/98gxl8sw1y9vqi6cjr0jnb0j72yq9c1k-keepassxc-2.3.3...
postPatchMkspecs
postPatchMkspecs
```
