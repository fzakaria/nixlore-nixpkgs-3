From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apparmor: 2.12.0 -> 2.13.1
Date: Tue, 16 Oct 2018 11:00:44 +0000
Message-ID: <48550.c430194496@nixpkgs.nixlore.dev>
In-Reply-To: <48550@nixpkgs.nixlore.dev>
References: <48550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48550#issuecomment-430194496
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48550&attempt_id=26323205-fba8-4d2f-a799-ca3728b505a0)

Attempted: systemd, libvirt, runc, lxc, apparmor-parser

The following builds were skipped because they don't evaluate on aarch64-linux: libguestfs

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/r3d26ns8xp1y56n11vm7l6rv9yvlk506-mercurial-4.7.2/lib  /nix/store/r3d26ns8xp1y56n11vm7l6rv9yvlk506-mercurial-4.7.2/bin
patching script interpreter paths in /nix/store/r3d26ns8xp1y56n11vm7l6rv9yvlk506-mercurial-4.7.2
/nix/store/r3d26ns8xp1y56n11vm7l6rv9yvlk506-mercurial-4.7.2/share/cgi-bin/hgweb.cgi: interpreter directive changed from "/usr/bin/env python" to "/nix/store/74b1xd5srd6ja54xwznvbrd5hcfl6k1n-python-2.7.15/bin/python"
checking for references to /build in /nix/store/r3d26ns8xp1y56n11vm7l6rv9yvlk506-mercurial-4.7.2...
wrapping `/nix/store/r3d26ns8xp1y56n11vm7l6rv9yvlk506-mercurial-4.7.2/bin/.hg-wrapped'...
cannot build derivation '/nix/store/avr342m25495if2lb50p8gcm7wr6k1jz-go-1.11.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fhz8dinvw6c4kfcsc8f2wyp03jr4h8yr-govers-20150109-3b5f175.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2rrl9xlmsq0v13ziszhf5y65z683ymcf-go-md2man-1.0.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0b3a6v8ly8lc64w8w2bs487n00yhdsds-runc-1.0.0-rc5.drv': 2 dependencies couldn't be built
error: build of '/nix/store/0b3a6v8ly8lc64w8w2bs487n00yhdsds-runc-1.0.0-rc5.drv' failed
```
