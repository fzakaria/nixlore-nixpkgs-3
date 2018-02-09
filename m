From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init libdmg-hfsplus, use instead of xpwn to fix Linux xcode extraction
Date: Fri, 09 Feb 2018 12:48:04 +0000
Message-ID: <34503.c364424821@nixpkgs.nixlore.dev>
In-Reply-To: <34503@nixpkgs.nixlore.dev>
References: <34503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34503#issuecomment-364424821
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34503&attempt_id=b9b31c6d-24ce-4d55-afed-436131b52da5)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qyzzpr2571pfjm6naxkka4wmk3q7lfdq-libdmg-hfsplus-2016-01-31
shrinking /nix/store/qyzzpr2571pfjm6naxkka4wmk3q7lfdq-libdmg-hfsplus-2016-01-31/bin/hfsplus
shrinking /nix/store/qyzzpr2571pfjm6naxkka4wmk3q7lfdq-libdmg-hfsplus-2016-01-31/bin/hdutil
shrinking /nix/store/qyzzpr2571pfjm6naxkka4wmk3q7lfdq-libdmg-hfsplus-2016-01-31/bin/dmg
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qyzzpr2571pfjm6naxkka4wmk3q7lfdq-libdmg-hfsplus-2016-01-31/bin
patching script interpreter paths in /nix/store/qyzzpr2571pfjm6naxkka4wmk3q7lfdq-libdmg-hfsplus-2016-01-31
checking for references to /build in /nix/store/qyzzpr2571pfjm6naxkka4wmk3q7lfdq-libdmg-hfsplus-2016-01-31...
/nix/store/qyzzpr2571pfjm6naxkka4wmk3q7lfdq-libdmg-hfsplus-2016-01-31
```
