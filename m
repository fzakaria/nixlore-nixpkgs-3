From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libroxml: init at 2.3.0 and osm2xmap: init at 2.0 c1f7b68
Date: Sat, 03 Feb 2018 18:44:20 +0000
Message-ID: <30068.c362843911@nixpkgs.nixlore.dev>
In-Reply-To: <30068@nixpkgs.nixlore.dev>
References: <30068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30068#issuecomment-362843911
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.30068&attempt_id=none)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/znzp6rsxfwb0irhjj9byz73npw189zq7-osm2xmap-2.0
shrinking /nix/store/znzp6rsxfwb0irhjj9byz73npw189zq7-osm2xmap-2.0/bin/osm2xmap
gzipping man pages under /nix/store/znzp6rsxfwb0irhjj9byz73npw189zq7-osm2xmap-2.0/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/znzp6rsxfwb0irhjj9byz73npw189zq7-osm2xmap-2.0/bin 
patching script interpreter paths in /nix/store/znzp6rsxfwb0irhjj9byz73npw189zq7-osm2xmap-2.0
checking for references to /tmp/nix-build-osm2xmap-2.0.drv-0 in /nix/store/znzp6rsxfwb0irhjj9byz73npw189zq7-osm2xmap-2.0...
/nix/store/znzp6rsxfwb0irhjj9byz73npw189zq7-osm2xmap-2.0
/nix/store/plp5zf1alfh018mvqfzyh8n8dxbkb171-libroxml-2.3.0
```
