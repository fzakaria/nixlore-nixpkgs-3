From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remmina: clean up
Date: Sat, 27 Oct 2018 13:49:58 +0000
Message-ID: <49254.c433621984@nixpkgs.nixlore.dev>
In-Reply-To: <49254@nixpkgs.nixlore.dev>
References: <49254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49254#issuecomment-433621984
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49254&attempt_id=16c7ae40-eacb-4cf7-8eba-e2b72c2df059)

Attempted: remmina

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/hyw0dp8qwmydn5i6dzhxmf2bkfl9vl49-spice-gtk-0.35/lib  /nix/store/hyw0dp8qwmydn5i6dzhxmf2bkfl9vl49-spice-gtk-0.35/bin
patching script interpreter paths in /nix/store/hyw0dp8qwmydn5i6dzhxmf2bkfl9vl49-spice-gtk-0.35
checking for references to /build in /nix/store/hyw0dp8qwmydn5i6dzhxmf2bkfl9vl49-spice-gtk-0.35...
shrinking RPATHs of ELF executables and libraries in /nix/store/w388w5q7j5mjh85w3ciyjf8y40fn64vf-spice-gtk-0.35-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w388w5q7j5mjh85w3ciyjf8y40fn64vf-spice-gtk-0.35-dev/lib
patching script interpreter paths in /nix/store/w388w5q7j5mjh85w3ciyjf8y40fn64vf-spice-gtk-0.35-dev
checking for references to /build in /nix/store/w388w5q7j5mjh85w3ciyjf8y40fn64vf-spice-gtk-0.35-dev...
cannot build derivation '/nix/store/ihqyd787750aqv2l5yp93pqdl6676qnk-remmina-19.03pre-git.drv': 2 dependencies couldn't be built
error: build of '/nix/store/ihqyd787750aqv2l5yp93pqdl6676qnk-remmina-19.03pre-git.drv' failed
```
