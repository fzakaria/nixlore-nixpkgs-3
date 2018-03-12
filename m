From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lumail: 2.9 -> 3.1
Date: Mon, 12 Mar 2018 15:37:22 +0000
Message-ID: <32710.c372353821@nixpkgs.nixlore.dev>
In-Reply-To: <32710@nixpkgs.nixlore.dev>
References: <32710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32710#issuecomment-372353821
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.32710&attempt_id=8b35a3a9-9564-4a5c-a96b-7123a88db2bb)

Attempted: lumail

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8dcnmph0gsins3xdc7fqfkp1yqmd7axf-lumail-3.1
shrinking /nix/store/8dcnmph0gsins3xdc7fqfkp1yqmd7axf-lumail-3.1/bin/.lumail2-wrapped
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8dcnmph0gsins3xdc7fqfkp1yqmd7axf-lumail-3.1/bin 
patching script interpreter paths in /nix/store/8dcnmph0gsins3xdc7fqfkp1yqmd7axf-lumail-3.1
checking for references to /tmp/nix-build-lumail-3.1.drv-0 in /nix/store/8dcnmph0gsins3xdc7fqfkp1yqmd7axf-lumail-3.1...
/nix/store/8dcnmph0gsins3xdc7fqfkp1yqmd7axf-lumail-3.1
```
