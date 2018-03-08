From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chessx: 1.4.0 -> 1.4.6
Date: Thu, 08 Mar 2018 15:27:23 +0000
Message-ID: <36498.c371521053@nixpkgs.nixlore.dev>
In-Reply-To: <36498@nixpkgs.nixlore.dev>
References: <36498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36498#issuecomment-371521053
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36498&attempt_id=5f530132-d13a-4dab-8e7e-f2a7fa04ac2a)

Partial log (click to expand)
```
RCC: Error in 'resources.qrc': Cannot find file 'i18n/chessx_de.qm'
RCC: Error in 'resources.qrc': Cannot find file 'i18n/chessx_fr.qm'
RCC: Error in 'resources.qrc': Cannot find file 'i18n/chessx_it.qm'
RCC: Error in 'resources.qrc': Cannot find file 'i18n/chessx_cz.qm'
RCC: Error in 'resources.qrc': Cannot find file 'i18n/chessx_ru.qm'
building
build flags: SHELL=/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash
make: *** No rule to make target 'mac_osx/qt_menu.nib', needed by 'release/chessx.app/Contents/Resources/qt_menu.nib'.  Stop.
builder for '/nix/store/b8xfca4l64g060q2k1jirdv66plap1cr-chessx-1.4.6.drv' failed with exit code 2
error: build of '/nix/store/b8xfca4l64g060q2k1jirdv66plap1cr-chessx-1.4.6.drv' failed
```
