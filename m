From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnustep.gorm: 1.2.22 -> 1.2.23
Date: Tue, 20 Mar 2018 10:36:59 +0000
Message-ID: <37430.c374550059@nixpkgs.nixlore.dev>
In-Reply-To: <37430@nixpkgs.nixlore.dev>
References: <37430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37430#issuecomment-374550059
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37430&attempt_id=f0b040a8-ddcd-4a2a-a0b6-fe9a4de38c0a)

Attempted: gnustep.gorm

Partial log (click to expand)
```
shrinking /nix/store/7av5rw52gshskzv22gvrg0gwcpam98jv-gorm-1.2.23/lib/GNUstep/Applications/Gorm.app/Resources/Nib.plugin/Nib
shrinking /nix/store/7av5rw52gshskzv22gvrg0gwcpam98jv-gorm-1.2.23/lib/GNUstep/Applications/Gorm.app/Resources/4Data.palette/4Data
shrinking /nix/store/7av5rw52gshskzv22gvrg0gwcpam98jv-gorm-1.2.23/lib/GNUstep/Applications/Gorm.app/Resources/GModel.plugin/GModel
shrinking /nix/store/7av5rw52gshskzv22gvrg0gwcpam98jv-gorm-1.2.23/lib/GNUstep/Applications/Gorm.app/Resources/2Controls.palette/2Controls
shrinking /nix/store/7av5rw52gshskzv22gvrg0gwcpam98jv-gorm-1.2.23/lib/GNUstep/Applications/Gorm.app/Resources/1Windows.palette/1Windows
shrinking /nix/store/7av5rw52gshskzv22gvrg0gwcpam98jv-gorm-1.2.23/lib/libGormCore.so.1.2.23
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7av5rw52gshskzv22gvrg0gwcpam98jv-gorm-1.2.23/lib  /nix/store/7av5rw52gshskzv22gvrg0gwcpam98jv-gorm-1.2.23/bin
patching script interpreter paths in /nix/store/7av5rw52gshskzv22gvrg0gwcpam98jv-gorm-1.2.23
checking for references to /tmp/nix-build-gorm-1.2.23.drv-0 in /nix/store/7av5rw52gshskzv22gvrg0gwcpam98jv-gorm-1.2.23...
```
