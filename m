From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autorandr: 1.4 -> 1.5
Date: Sun, 08 Apr 2018 07:15:39 +0000
Message-ID: <38604.c379526957@nixpkgs.nixlore.dev>
In-Reply-To: <38604@nixpkgs.nixlore.dev>
References: <38604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38604#issuecomment-379526957
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38604&attempt_id=0c9fad6a-6ab2-4a99-a654-14c07686cce1)

Attempted: autorandr

Partial log (click to expand)
```
    udevadm control --reload-rules

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l7fswm2vcicwrqnv416f38dgvldxnb6a-autorandr-1.5
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l7fswm2vcicwrqnv416f38dgvldxnb6a-autorandr-1.5/lib  /nix/store/l7fswm2vcicwrqnv416f38dgvldxnb6a-autorandr-1.5/bin
patching script interpreter paths in /nix/store/l7fswm2vcicwrqnv416f38dgvldxnb6a-autorandr-1.5
/nix/store/l7fswm2vcicwrqnv416f38dgvldxnb6a-autorandr-1.5/bin/autorandr: interpreter directive changed from "/usr/bin/env python" to "/nix/store/dm6n8imydr8bdhr4j6l6wwfx8h99h781-python3-3.6.4/bin/python"
checking for references to /build in /nix/store/l7fswm2vcicwrqnv416f38dgvldxnb6a-autorandr-1.5...
/nix/store/l7fswm2vcicwrqnv416f38dgvldxnb6a-autorandr-1.5
```
