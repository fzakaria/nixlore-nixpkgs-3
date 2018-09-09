From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: 13.0.6 -> 14.0.0
Date: Sun, 09 Sep 2018 11:12:53 +0000
Message-ID: <46408.c419708646@nixpkgs.nixlore.dev>
In-Reply-To: <46408@nixpkgs.nixlore.dev>
References: <46408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46408#issuecomment-419708646
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46408&attempt_id=946d96ad-ff7a-4b98-aee2-bcef68d53ece)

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
