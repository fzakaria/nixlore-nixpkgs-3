From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bip: Fix build
Date: Sat, 10 Mar 2018 17:59:10 +0000
Message-ID: <36764.c372050033@nixpkgs.nixlore.dev>
In-Reply-To: <36764@nixpkgs.nixlore.dev>
References: <36764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36764#issuecomment-372050033
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36764&attempt_id=ea80e25d-906c-4b3b-b602-60f810720c35)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2lphabhb36f4fk2x9nxr9niv8srsfq3s-bip-0.8.9
shrinking /nix/store/2lphabhb36f4fk2x9nxr9niv8srsfq3s-bip-0.8.9/bin/bipmkpw
shrinking /nix/store/2lphabhb36f4fk2x9nxr9niv8srsfq3s-bip-0.8.9/bin/bip
gzipping man pages under /nix/store/2lphabhb36f4fk2x9nxr9niv8srsfq3s-bip-0.8.9/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2lphabhb36f4fk2x9nxr9niv8srsfq3s-bip-0.8.9/bin
patching script interpreter paths in /nix/store/2lphabhb36f4fk2x9nxr9niv8srsfq3s-bip-0.8.9
checking for references to /build in /nix/store/2lphabhb36f4fk2x9nxr9niv8srsfq3s-bip-0.8.9...
/nix/store/2lphabhb36f4fk2x9nxr9niv8srsfq3s-bip-0.8.9
```
