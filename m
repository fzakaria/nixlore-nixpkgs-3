From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick7: 7.0.7-35 -> 7.0.8-2
Date: Sun, 24 Jun 2018 05:27:26 +0000
Message-ID: <42494.c399730540@nixpkgs.nixlore.dev>
In-Reply-To: <42494@nixpkgs.nixlore.dev>
References: <42494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42494#issuecomment-399730540
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42494&attempt_id=eb1f5cb9-0eb5-44ba-a366-59a172ff8ad4)

Attempted: imagemagick7

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/b9j5lsqw2zrmikbmflyrz34bhdfg45m7-imagemagick-7.0.8-2-dev/lib  /nix/store/b9j5lsqw2zrmikbmflyrz34bhdfg45m7-imagemagick-7.0.8-2-dev/bin
patching script interpreter paths in /nix/store/b9j5lsqw2zrmikbmflyrz34bhdfg45m7-imagemagick-7.0.8-2-dev
/nix/store/b9j5lsqw2zrmikbmflyrz34bhdfg45m7-imagemagick-7.0.8-2-dev/bin/Magick++-config: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/b9j5lsqw2zrmikbmflyrz34bhdfg45m7-imagemagick-7.0.8-2-dev/bin/MagickWand-config: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/b9j5lsqw2zrmikbmflyrz34bhdfg45m7-imagemagick-7.0.8-2-dev/bin/MagickCore-config: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/b9j5lsqw2zrmikbmflyrz34bhdfg45m7-imagemagick-7.0.8-2-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/ql0arzmf9l149ik6b32y3wzqn98ngdxb-imagemagick-7.0.8-2-doc
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ql0arzmf9l149ik6b32y3wzqn98ngdxb-imagemagick-7.0.8-2-doc
checking for references to /build in /nix/store/ql0arzmf9l149ik6b32y3wzqn98ngdxb-imagemagick-7.0.8-2-doc...
```
