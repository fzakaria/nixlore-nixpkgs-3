From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwinfo: 21.55 -> 21.56
Date: Wed, 04 Jul 2018 06:40:50 +0000
Message-ID: <42998.c402379178@nixpkgs.nixlore.dev>
In-Reply-To: <42998@nixpkgs.nixlore.dev>
References: <42998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42998#issuecomment-402379178
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42998&attempt_id=71fc85c9-b5a0-4616-a34c-763c990816ea)

Attempted: hwinfo

Partial log (click to expand)
```
shrinking /nix/store/vdfyjf4l15gl2mqav1239p3324nxc1cx-hwinfo-21.56/bin/check_hd
shrinking /nix/store/vdfyjf4l15gl2mqav1239p3324nxc1cx-hwinfo-21.56/bin/mk_isdnhwdb
shrinking /nix/store/vdfyjf4l15gl2mqav1239p3324nxc1cx-hwinfo-21.56/lib/libhd.so.21.56
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vdfyjf4l15gl2mqav1239p3324nxc1cx-hwinfo-21.56/lib  /nix/store/vdfyjf4l15gl2mqav1239p3324nxc1cx-hwinfo-21.56/bin
patching script interpreter paths in /nix/store/vdfyjf4l15gl2mqav1239p3324nxc1cx-hwinfo-21.56
/nix/store/vdfyjf4l15gl2mqav1239p3324nxc1cx-hwinfo-21.56/bin/convert_hd: interpreter directive changed from " /usr/bin/perl" to "/nix/store/vawc9a89l53mf05yq0k1910q7dakd99w-perl-5.24.3/bin/perl"
/nix/store/vdfyjf4l15gl2mqav1239p3324nxc1cx-hwinfo-21.56/bin/getsysinfo: interpreter directive changed from " /bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/vdfyjf4l15gl2mqav1239p3324nxc1cx-hwinfo-21.56...
/nix/store/vdfyjf4l15gl2mqav1239p3324nxc1cx-hwinfo-21.56
```
