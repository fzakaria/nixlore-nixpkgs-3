From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autorandr: 1.1 -> 1.4
Date: Tue, 06 Feb 2018 05:38:34 +0000
Message-ID: <34649.c363316544@nixpkgs.nixlore.dev>
In-Reply-To: <34649@nixpkgs.nixlore.dev>
References: <34649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34649#issuecomment-363316544
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34649&attempt_id=f74ef9eb-1111-4cf5-aa12-8b710a89879f)

Partial log (click to expand)
```
    udevadm control --reload-rules

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vk5f5qhb0gx3180wfh10h8ck3lyb92p9-autorandr-1.4
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vk5f5qhb0gx3180wfh10h8ck3lyb92p9-autorandr-1.4/lib  /nix/store/vk5f5qhb0gx3180wfh10h8ck3lyb92p9-autorandr-1.4/bin
patching script interpreter paths in /nix/store/vk5f5qhb0gx3180wfh10h8ck3lyb92p9-autorandr-1.4
/nix/store/vk5f5qhb0gx3180wfh10h8ck3lyb92p9-autorandr-1.4/bin/autorandr: interpreter directive changed from "/usr/bin/env python" to "/nix/store/4yfkb61l14x37pkqdmg4ck61xh5wg49z-python3-3.6.4/bin/python"
checking for references to /build in /nix/store/vk5f5qhb0gx3180wfh10h8ck3lyb92p9-autorandr-1.4...
/nix/store/vk5f5qhb0gx3180wfh10h8ck3lyb92p9-autorandr-1.4
```
