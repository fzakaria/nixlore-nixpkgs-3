From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Update and introduce Godot and godot_headers
Date: Tue, 20 Mar 2018 17:49:40 +0000
Message-ID: <34971.c374693807@nixpkgs.nixlore.dev>
In-Reply-To: <34971@nixpkgs.nixlore.dev>
References: <34971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34971#issuecomment-374693807
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34971&attempt_id=f04249cc-a8c3-423d-b574-556ce20298c4)

Attempted: godot_headers

The following builds were skipped because they don't evaluate on aarch64-linux: godot

Partial log (click to expand)
```
configuring
no configure script, doing nothing
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9lamqwqzs005fhxm0pyvl21ri3jaqmg8-godot_headers
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/9lamqwqzs005fhxm0pyvl21ri3jaqmg8-godot_headers
checking for references to /build in /nix/store/9lamqwqzs005fhxm0pyvl21ri3jaqmg8-godot_headers...
/nix/store/9lamqwqzs005fhxm0pyvl21ri3jaqmg8-godot_headers
```
