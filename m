From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: 13.0.6 -> 14.0.0
Date: Thu, 20 Sep 2018 14:58:21 +0000
Message-ID: <46990.c423215584@nixpkgs.nixlore.dev>
In-Reply-To: <46990@nixpkgs.nixlore.dev>
References: <46990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46990#issuecomment-423215584
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46990&attempt_id=a13edebd-5677-4106-8a72-9922f6f4c842)

Attempted: nextcloud

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/65q3a6l8gr3zh49s1yq5xbvfriwv7gpy-nextcloud-14.0.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/65q3a6l8gr3zh49s1yq5xbvfriwv7gpy-nextcloud-14.0.0/lib
patching script interpreter paths in /nix/store/65q3a6l8gr3zh49s1yq5xbvfriwv7gpy-nextcloud-14.0.0
checking for references to /build in /nix/store/65q3a6l8gr3zh49s1yq5xbvfriwv7gpy-nextcloud-14.0.0...
/nix/store/65q3a6l8gr3zh49s1yq5xbvfriwv7gpy-nextcloud-14.0.0
```
