From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwinfo: 21.50 -> 21.52
Date: Tue, 27 Feb 2018 03:51:49 +0000
Message-ID: <35726.c368738791@nixpkgs.nixlore.dev>
In-Reply-To: <35726@nixpkgs.nixlore.dev>
References: <35726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35726#issuecomment-368738791
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35726&attempt_id=680bbe7a-44c0-4598-93e0-762cf9a4de1e)

Partial log (click to expand)
```
shrinking /nix/store/2bcbhdbfzj4sxv3f7nbrlc6zr22nqd69-hwinfo-21.52/bin/mk_isdnhwdb
shrinking /nix/store/2bcbhdbfzj4sxv3f7nbrlc6zr22nqd69-hwinfo-21.52/bin/check_hd
shrinking /nix/store/2bcbhdbfzj4sxv3f7nbrlc6zr22nqd69-hwinfo-21.52/bin/hwinfo
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2bcbhdbfzj4sxv3f7nbrlc6zr22nqd69-hwinfo-21.52/lib  /nix/store/2bcbhdbfzj4sxv3f7nbrlc6zr22nqd69-hwinfo-21.52/bin
patching script interpreter paths in /nix/store/2bcbhdbfzj4sxv3f7nbrlc6zr22nqd69-hwinfo-21.52
/nix/store/2bcbhdbfzj4sxv3f7nbrlc6zr22nqd69-hwinfo-21.52/bin/getsysinfo: interpreter directive changed from " /bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/2bcbhdbfzj4sxv3f7nbrlc6zr22nqd69-hwinfo-21.52/bin/convert_hd: interpreter directive changed from " /usr/bin/perl" to "/nix/store/g1naqig0jxakwmf8688d95xfm8xch4dm-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/2bcbhdbfzj4sxv3f7nbrlc6zr22nqd69-hwinfo-21.52...
/nix/store/2bcbhdbfzj4sxv3f7nbrlc6zr22nqd69-hwinfo-21.52
```
