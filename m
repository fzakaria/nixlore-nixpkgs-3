From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwinfo: 21.56 -> 21.57
Date: Wed, 03 Oct 2018 18:20:20 +0000
Message-ID: <47787.c426742889@nixpkgs.nixlore.dev>
In-Reply-To: <47787@nixpkgs.nixlore.dev>
References: <47787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47787#issuecomment-426742889
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47787&attempt_id=703c2e4e-aaf4-4c11-833e-b0b4681bb25b)

Attempted: hwinfo

Partial log (click to expand)
```
shrinking /nix/store/b1nw23l1fpi8v0xqchssi8nbndy53rgw-hwinfo-21.57/bin/hwinfo
shrinking /nix/store/b1nw23l1fpi8v0xqchssi8nbndy53rgw-hwinfo-21.57/bin/mk_isdnhwdb
shrinking /nix/store/b1nw23l1fpi8v0xqchssi8nbndy53rgw-hwinfo-21.57/bin/check_hd
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b1nw23l1fpi8v0xqchssi8nbndy53rgw-hwinfo-21.57/lib  /nix/store/b1nw23l1fpi8v0xqchssi8nbndy53rgw-hwinfo-21.57/bin
patching script interpreter paths in /nix/store/b1nw23l1fpi8v0xqchssi8nbndy53rgw-hwinfo-21.57
/nix/store/b1nw23l1fpi8v0xqchssi8nbndy53rgw-hwinfo-21.57/bin/convert_hd: interpreter directive changed from " /usr/bin/perl" to "/nix/store/hjn5kq7yq18z31ajq7lfd6imjwz21lh6-perl-5.28.0/bin/perl"
/nix/store/b1nw23l1fpi8v0xqchssi8nbndy53rgw-hwinfo-21.57/bin/getsysinfo: interpreter directive changed from " /bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/b1nw23l1fpi8v0xqchssi8nbndy53rgw-hwinfo-21.57...
/nix/store/b1nw23l1fpi8v0xqchssi8nbndy53rgw-hwinfo-21.57
```
