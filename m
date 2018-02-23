From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Update and introduce Godot and godot_headers
Date: Fri, 23 Feb 2018 20:10:12 +0000
Message-ID: <34971.c368125334@nixpkgs.nixlore.dev>
In-Reply-To: <34971@nixpkgs.nixlore.dev>
References: <34971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34971#issuecomment-368125334
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34971&attempt_id=1a97138f-41a4-434a-9658-30c9d96e74c9)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ggnlh061ikdr36xh5ay1ak7yrnkzix0v-godot-3.0
shrinking /nix/store/ggnlh061ikdr36xh5ay1ak7yrnkzix0v-godot-3.0/bin/godot
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ggnlh061ikdr36xh5ay1ak7yrnkzix0v-godot-3.0/bin 
patching script interpreter paths in /nix/store/ggnlh061ikdr36xh5ay1ak7yrnkzix0v-godot-3.0
checking for references to /tmp/nix-build-godot-3.0.drv-0 in /nix/store/ggnlh061ikdr36xh5ay1ak7yrnkzix0v-godot-3.0...
/nix/store/ggnlh061ikdr36xh5ay1ak7yrnkzix0v-godot-3.0
/nix/store/j0lzvrk0yysazx8kdraxyrf1zrm5gwa1-godot_headers
```
