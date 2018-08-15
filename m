From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] indicator-application-gtk3: 12.10.0 -> 12.10.1
Date: Wed, 15 Aug 2018 22:26:58 +0000
Message-ID: <45052.c413358607@nixpkgs.nixlore.dev>
In-Reply-To: <45052@nixpkgs.nixlore.dev>
References: <45052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45052#issuecomment-413358607
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45052&attempt_id=be0ab038-92ef-4255-8036-feb3d469e435)

Attempted: indicator-application-gtk3

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0fmicd36598hlvj4kysc041k0i9as0a0-indicator-application-gtk3-12.10.1
shrinking /nix/store/0fmicd36598hlvj4kysc041k0i9as0a0-indicator-application-gtk3-12.10.1/lib/libapplication.so
shrinking /nix/store/0fmicd36598hlvj4kysc041k0i9as0a0-indicator-application-gtk3-12.10.1/libexec/indicator-application/indicator-application-service
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0fmicd36598hlvj4kysc041k0i9as0a0-indicator-application-gtk3-12.10.1/lib  /nix/store/0fmicd36598hlvj4kysc041k0i9as0a0-indicator-application-gtk3-12.10.1/libexec
patching script interpreter paths in /nix/store/0fmicd36598hlvj4kysc041k0i9as0a0-indicator-application-gtk3-12.10.1
checking for references to /build in /nix/store/0fmicd36598hlvj4kysc041k0i9as0a0-indicator-application-gtk3-12.10.1...
/nix/store/0fmicd36598hlvj4kysc041k0i9as0a0-indicator-application-gtk3-12.10.1
```
