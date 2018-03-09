From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdcc: 3.6.0 -> 3.7.0
Date: Fri, 09 Mar 2018 20:06:24 +0000
Message-ID: <36685.c371930910@nixpkgs.nixlore.dev>
In-Reply-To: <36685@nixpkgs.nixlore.dev>
References: <36685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36685#issuecomment-371930910
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36685&attempt_id=c71291ba-195a-4823-b425-d71f73fe297e)

Partial log (click to expand)
```
shrinking /nix/store/5nmd8b8ix11ajm3jx1h6b6n2gyx169lv-sdcc-3.7.0/bin/shc08
shrinking /nix/store/5nmd8b8ix11ajm3jx1h6b6n2gyx169lv-sdcc-3.7.0/bin/stlcs
shrinking /nix/store/5nmd8b8ix11ajm3jx1h6b6n2gyx169lv-sdcc-3.7.0/bin/sz80
shrinking /nix/store/5nmd8b8ix11ajm3jx1h6b6n2gyx169lv-sdcc-3.7.0/bin/s51
shrinking /nix/store/5nmd8b8ix11ajm3jx1h6b6n2gyx169lv-sdcc-3.7.0/bin/sdcdb
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5nmd8b8ix11ajm3jx1h6b6n2gyx169lv-sdcc-3.7.0/bin
patching script interpreter paths in /nix/store/5nmd8b8ix11ajm3jx1h6b6n2gyx169lv-sdcc-3.7.0
/nix/store/5nmd8b8ix11ajm3jx1h6b6n2gyx169lv-sdcc-3.7.0/share/sdcc/lib/src/pic16/libio/mkmk.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/5nmd8b8ix11ajm3jx1h6b6n2gyx169lv-sdcc-3.7.0...
```
