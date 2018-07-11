From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libndctl: 61.1 -> 61.2
Date: Wed, 11 Jul 2018 10:02:27 +0000
Message-ID: <43332.c404115210@nixpkgs.nixlore.dev>
In-Reply-To: <43332@nixpkgs.nixlore.dev>
References: <43332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43332#issuecomment-404115210
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43332&attempt_id=a88cacf0-ba37-46c8-aa83-4b67a0e87110)

Attempted: gvfs

Partial log (click to expand)
```
/nix/store/k8f54vycwaq9xgs38dhz6nsash5s2m2a-gvfs-1.36.2/bin/gvfs-mkdir: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/k8f54vycwaq9xgs38dhz6nsash5s2m2a-gvfs-1.36.2/bin/gvfs-mime: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/k8f54vycwaq9xgs38dhz6nsash5s2m2a-gvfs-1.36.2/bin/gvfs-copy: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/k8f54vycwaq9xgs38dhz6nsash5s2m2a-gvfs-1.36.2/bin/gvfs-mount: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/k8f54vycwaq9xgs38dhz6nsash5s2m2a-gvfs-1.36.2/bin/gvfs-open: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/k8f54vycwaq9xgs38dhz6nsash5s2m2a-gvfs-1.36.2/bin/gvfs-info: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/k8f54vycwaq9xgs38dhz6nsash5s2m2a-gvfs-1.36.2/bin/gvfs-trash: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/k8f54vycwaq9xgs38dhz6nsash5s2m2a-gvfs-1.36.2/bin/gvfs-monitor-dir: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/k8f54vycwaq9xgs38dhz6nsash5s2m2a-gvfs-1.36.2...
/nix/store/k8f54vycwaq9xgs38dhz6nsash5s2m2a-gvfs-1.36.2
```
