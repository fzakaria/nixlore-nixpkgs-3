From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init libdmg-hfsplus, use instead of xpwn to fix Linux xcode extraction
Date: Fri, 09 Feb 2018 12:48:01 +0000
Message-ID: <34503.c364424812@nixpkgs.nixlore.dev>
In-Reply-To: <34503@nixpkgs.nixlore.dev>
References: <34503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34503#issuecomment-364424812
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34503&attempt_id=0667c07a-88eb-441e-a3c7-48bddc974ce8)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mzshr8xjkkgrby3g58nn38difcfzqi0p-libdmg-hfsplus-2016-01-31
shrinking /nix/store/mzshr8xjkkgrby3g58nn38difcfzqi0p-libdmg-hfsplus-2016-01-31/bin/hfsplus
shrinking /nix/store/mzshr8xjkkgrby3g58nn38difcfzqi0p-libdmg-hfsplus-2016-01-31/bin/dmg
shrinking /nix/store/mzshr8xjkkgrby3g58nn38difcfzqi0p-libdmg-hfsplus-2016-01-31/bin/hdutil
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mzshr8xjkkgrby3g58nn38difcfzqi0p-libdmg-hfsplus-2016-01-31/bin 
patching script interpreter paths in /nix/store/mzshr8xjkkgrby3g58nn38difcfzqi0p-libdmg-hfsplus-2016-01-31
checking for references to /tmp/nix-build-libdmg-hfsplus-2016-01-31.drv-0 in /nix/store/mzshr8xjkkgrby3g58nn38difcfzqi0p-libdmg-hfsplus-2016-01-31...
/nix/store/mzshr8xjkkgrby3g58nn38difcfzqi0p-libdmg-hfsplus-2016-01-31
```
