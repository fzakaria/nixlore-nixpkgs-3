From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exfat: 1.2.8 -> 1.3.0
Date: Sat, 15 Sep 2018 08:59:28 +0000
Message-ID: <46689.c421542606@nixpkgs.nixlore.dev>
In-Reply-To: <46689@nixpkgs.nixlore.dev>
References: <46689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46689#issuecomment-421542606
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46689&attempt_id=adc3ae5e-8ec6-4d13-be0a-93b0f880094d)

Attempted: exfat

Partial log (click to expand)
```
shrinking /nix/store/cyv1mqcr5np3il40ql14ralbk7lyrs9c-exfat-1.3.0/sbin/mkexfatfs
shrinking /nix/store/cyv1mqcr5np3il40ql14ralbk7lyrs9c-exfat-1.3.0/sbin/exfatfsck
shrinking /nix/store/cyv1mqcr5np3il40ql14ralbk7lyrs9c-exfat-1.3.0/sbin/mount.exfat-fuse
gzipping man pages under /nix/store/cyv1mqcr5np3il40ql14ralbk7lyrs9c-exfat-1.3.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cyv1mqcr5np3il40ql14ralbk7lyrs9c-exfat-1.3.0/sbin
patching script interpreter paths in /nix/store/cyv1mqcr5np3il40ql14ralbk7lyrs9c-exfat-1.3.0
checking for references to /build in /nix/store/cyv1mqcr5np3il40ql14ralbk7lyrs9c-exfat-1.3.0...
moving /nix/store/cyv1mqcr5np3il40ql14ralbk7lyrs9c-exfat-1.3.0/sbin/* to /nix/store/cyv1mqcr5np3il40ql14ralbk7lyrs9c-exfat-1.3.0/bin
/nix/store/cyv1mqcr5np3il40ql14ralbk7lyrs9c-exfat-1.3.0
```
