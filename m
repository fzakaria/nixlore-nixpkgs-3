From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bleachbit: 1.12 -> 2.0
Date: Thu, 08 Mar 2018 15:42:29 +0000
Message-ID: <36478.c371525927@nixpkgs.nixlore.dev>
In-Reply-To: <36478@nixpkgs.nixlore.dev>
References: <36478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36478#issuecomment-371525927
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36478&attempt_id=010345fe-3136-4fc1-acaf-398ee315dd50)

Partial log (click to expand)
```
/build/bleachbit-2.0
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7l5jy7jp4i3gmx3ixpppmgwlyn3kcb6q-bleachbit-2.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7l5jy7jp4i3gmx3ixpppmgwlyn3kcb6q-bleachbit-2.0/lib  /nix/store/7l5jy7jp4i3gmx3ixpppmgwlyn3kcb6q-bleachbit-2.0/bin
patching script interpreter paths in /nix/store/7l5jy7jp4i3gmx3ixpppmgwlyn3kcb6q-bleachbit-2.0
checking for references to /build in /nix/store/7l5jy7jp4i3gmx3ixpppmgwlyn3kcb6q-bleachbit-2.0...
wrapping `/nix/store/7l5jy7jp4i3gmx3ixpppmgwlyn3kcb6q-bleachbit-2.0/bin/bleachbit'...
/nix/store/7l5jy7jp4i3gmx3ixpppmgwlyn3kcb6q-bleachbit-2.0
```
