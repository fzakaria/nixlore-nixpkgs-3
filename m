From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick7: 7.0.8-2 -> 7.0.8-6
Date: Fri, 13 Jul 2018 10:02:32 +0000
Message-ID: <43469.c404788022@nixpkgs.nixlore.dev>
In-Reply-To: <43469@nixpkgs.nixlore.dev>
References: <43469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43469#issuecomment-404788022
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43469&attempt_id=b41f4753-706f-44ba-8041-c55601be9f28)

Attempted: imagemagick7

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/vm696zhz7zx0r4q2cnq370nfiys91zyy-imagemagick-7.0.8-6-dev/lib  /nix/store/vm696zhz7zx0r4q2cnq370nfiys91zyy-imagemagick-7.0.8-6-dev/bin 
patching script interpreter paths in /nix/store/vm696zhz7zx0r4q2cnq370nfiys91zyy-imagemagick-7.0.8-6-dev
/nix/store/vm696zhz7zx0r4q2cnq370nfiys91zyy-imagemagick-7.0.8-6-dev/bin/Magick++-config: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/vm696zhz7zx0r4q2cnq370nfiys91zyy-imagemagick-7.0.8-6-dev/bin/MagickWand-config: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/vm696zhz7zx0r4q2cnq370nfiys91zyy-imagemagick-7.0.8-6-dev/bin/MagickCore-config: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /tmp/nix-build-imagemagick-7.0.8-6.drv-0 in /nix/store/vm696zhz7zx0r4q2cnq370nfiys91zyy-imagemagick-7.0.8-6-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/hxlildsxxldiwqrmwxbdwd29wdjzk867-imagemagick-7.0.8-6-doc
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/hxlildsxxldiwqrmwxbdwd29wdjzk867-imagemagick-7.0.8-6-doc
checking for references to /tmp/nix-build-imagemagick-7.0.8-6.drv-0 in /nix/store/hxlildsxxldiwqrmwxbdwd29wdjzk867-imagemagick-7.0.8-6-doc...
```
