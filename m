From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sambaMaster: 4.8.0_2018-01-25 -> 2018-03-09
Date: Tue, 13 Mar 2018 13:15:25 +0000
Message-ID: <36874.c372661020@nixpkgs.nixlore.dev>
In-Reply-To: <36874@nixpkgs.nixlore.dev>
References: <36874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36874#issuecomment-372661020
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36874&attempt_id=95dd6979-c47c-4705-99fe-1fccd232b892)

Attempted: sambaMaster

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fyfa1iwyfdsgdrhk4lvmxn6zz0blszib-samba-unstable-2018-03-09-dev/lib
patching script interpreter paths in /nix/store/fyfa1iwyfdsgdrhk4lvmxn6zz0blszib-samba-unstable-2018-03-09-dev
checking for references to /build in /nix/store/fyfa1iwyfdsgdrhk4lvmxn6zz0blszib-samba-unstable-2018-03-09-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/0r8lfzvayds4fl1vr3z394ggshs82xwm-samba-unstable-2018-03-09-man
gzipping man pages under /nix/store/0r8lfzvayds4fl1vr3z394ggshs82xwm-samba-unstable-2018-03-09-man/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/0r8lfzvayds4fl1vr3z394ggshs82xwm-samba-unstable-2018-03-09-man
checking for references to /build in /nix/store/0r8lfzvayds4fl1vr3z394ggshs82xwm-samba-unstable-2018-03-09-man...
/nix/store/xga46fp6ia6p1ilk3jr16lcrv53aa5rg-samba-unstable-2018-03-09
```
