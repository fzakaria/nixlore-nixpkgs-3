From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] screen-message: clean up icon-theme.cache
Date: Tue, 06 Mar 2018 20:56:47 +0000
Message-ID: <36394.c370925302@nixpkgs.nixlore.dev>
In-Reply-To: <36394@nixpkgs.nixlore.dev>
References: <36394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36394#issuecomment-370925302
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36394&attempt_id=e515ad3f-baff-4868-a1fe-265e2ef008fd)

Partial log (click to expand)
```
hicolorPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/65f7mm8gwa14j12ky8hrbi0gkfbjgz4l-screen-message-0.25
shrinking /nix/store/65f7mm8gwa14j12ky8hrbi0gkfbjgz4l-screen-message-0.25/bin/sm
gzipping man pages under /nix/store/65f7mm8gwa14j12ky8hrbi0gkfbjgz4l-screen-message-0.25/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/65f7mm8gwa14j12ky8hrbi0gkfbjgz4l-screen-message-0.25/bin 
patching script interpreter paths in /nix/store/65f7mm8gwa14j12ky8hrbi0gkfbjgz4l-screen-message-0.25
checking for references to /tmp/nix-build-screen-message-0.25.drv-0 in /nix/store/65f7mm8gwa14j12ky8hrbi0gkfbjgz4l-screen-message-0.25...
/nix/store/65f7mm8gwa14j12ky8hrbi0gkfbjgz4l-screen-message-0.25
```
