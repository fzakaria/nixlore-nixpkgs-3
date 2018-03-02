From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] corebird: 1.7.3 -> 1.7.4
Date: Fri, 02 Mar 2018 15:45:03 +0000
Message-ID: <36222.c369957771@nixpkgs.nixlore.dev>
In-Reply-To: <36222@nixpkgs.nixlore.dev>
References: <36222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36222#issuecomment-369957771
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36222&attempt_id=51cf3f86-5527-4489-b513-4840e6dbc68c)

Partial log (click to expand)
```
post-installation fixup
Wrapping program /nix/store/c4w4fqvm31afrhhshhpd1czzyva7dzz5-corebird-1.7.4/bin/corebird
shrinking RPATHs of ELF executables and libraries in /nix/store/c4w4fqvm31afrhhshhpd1czzyva7dzz5-corebird-1.7.4
shrinking /nix/store/c4w4fqvm31afrhhshhpd1czzyva7dzz5-corebird-1.7.4/bin/.corebird-wrapped
gzipping man pages under /nix/store/c4w4fqvm31afrhhshhpd1czzyva7dzz5-corebird-1.7.4/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/c4w4fqvm31afrhhshhpd1czzyva7dzz5-corebird-1.7.4/bin 
patching script interpreter paths in /nix/store/c4w4fqvm31afrhhshhpd1czzyva7dzz5-corebird-1.7.4
checking for references to /tmp/nix-build-corebird-1.7.4.drv-0 in /nix/store/c4w4fqvm31afrhhshhpd1czzyva7dzz5-corebird-1.7.4...
/nix/store/c4w4fqvm31afrhhshhpd1czzyva7dzz5-corebird-1.7.4
```
