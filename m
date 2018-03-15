From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seafile-client: 6.1.5 -> 6.1.6
Date: Thu, 15 Mar 2018 14:16:23 +0000
Message-ID: <37111.c373390603@nixpkgs.nixlore.dev>
In-Reply-To: <37111@nixpkgs.nixlore.dev>
References: <37111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37111#issuecomment-373390603
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37111&attempt_id=c8a71294-81a5-4b32-8116-c792b09c7481)

Attempted: seafile-client

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2nvw4dq6v70yhwwldqiiicyhbwll51d0-seafile-client-6.1.6
shrinking /nix/store/2nvw4dq6v70yhwwldqiiicyhbwll51d0-seafile-client-6.1.6/bin/.seafile-applet-wrapped
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2nvw4dq6v70yhwwldqiiicyhbwll51d0-seafile-client-6.1.6/bin
patching script interpreter paths in /nix/store/2nvw4dq6v70yhwwldqiiicyhbwll51d0-seafile-client-6.1.6
checking for references to /build in /nix/store/2nvw4dq6v70yhwwldqiiicyhbwll51d0-seafile-client-6.1.6...
postPatchMkspecs
postPatchMkspecs
/nix/store/2nvw4dq6v70yhwwldqiiicyhbwll51d0-seafile-client-6.1.6
```
