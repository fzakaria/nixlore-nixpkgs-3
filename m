From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chessx: fix build
Date: Sat, 08 Sep 2018 10:16:11 +0000
Message-ID: <46359.c419629559@nixpkgs.nixlore.dev>
In-Reply-To: <46359@nixpkgs.nixlore.dev>
References: <46359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46359#issuecomment-419629559
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46359&attempt_id=03235b70-f627-4a99-b798-9b88312a216b)

Attempted: chessx

Partial log (click to expand)
```
RCC: Error in 'resources.qrc': Cannot find file 'i18n/chessx_de.qm'
RCC: Error in 'resources.qrc': Cannot find file 'i18n/chessx_fr.qm'
RCC: Error in 'resources.qrc': Cannot find file 'i18n/chessx_it.qm'
RCC: Error in 'resources.qrc': Cannot find file 'i18n/chessx_cz.qm'
RCC: Error in 'resources.qrc': Cannot find file 'i18n/chessx_ru.qm'
building
build flags: SHELL=/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash
make: *** No rule to make target 'mac_osx/qt_menu.nib', needed by 'release/chessx.app/Contents/Resources/qt_menu.nib'.  Stop.
builder for '/nix/store/xnz0xz03jf556dpqm1rx66sbzi1d4maj-chessx-1.4.6.drv' failed with exit code 2
error: build of '/nix/store/xnz0xz03jf556dpqm1rx66sbzi1d4maj-chessx-1.4.6.drv' failed
```
