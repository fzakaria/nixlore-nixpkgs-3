From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixnote2: fix icon and version
Date: Fri, 09 Mar 2018 13:00:14 +0000
Message-ID: <36631.c371805932@nixpkgs.nixlore.dev>
In-Reply-To: <36631@nixpkgs.nixlore.dev>
References: <36631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36631#issuecomment-371805932
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36631&attempt_id=dd091a16-1f48-451f-8c0a-1ca99c3dfd90)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yxcy34lmzfzyrkp9739s5dbr13fvrwld-nixnote2-2.0.2
shrinking /nix/store/yxcy34lmzfzyrkp9739s5dbr13fvrwld-nixnote2-2.0.2/bin/nixnote2
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yxcy34lmzfzyrkp9739s5dbr13fvrwld-nixnote2-2.0.2/bin 
patching script interpreter paths in /nix/store/yxcy34lmzfzyrkp9739s5dbr13fvrwld-nixnote2-2.0.2
checking for references to /tmp/nix-build-nixnote2-2.0.2.drv-0 in /nix/store/yxcy34lmzfzyrkp9739s5dbr13fvrwld-nixnote2-2.0.2...
postPatchMkspecs
postPatchMkspecs
/nix/store/yxcy34lmzfzyrkp9739s5dbr13fvrwld-nixnote2-2.0.2
```
