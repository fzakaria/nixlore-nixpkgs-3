From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.12 -> 5.2.14
Date: Tue, 17 Jul 2018 16:37:38 +0000
Message-ID: <43659.c405647165@nixpkgs.nixlore.dev>
In-Reply-To: <43659@nixpkgs.nixlore.dev>
References: <43659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43659#issuecomment-405647165
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43659&attempt_id=2442c377-853a-4d98-bdd4-70be0e563e06)

Attempted: linuxPackages.virtualboxGuestAdditions, linuxPackages_latest.virtualboxGuestAdditions

Partial log (click to expand)
```
  CC      drivers/misc/echo/echo.mod.o
  CC      drivers/misc/eeprom/at24.mod.o
  CC      drivers/misc/eeprom/at25.mod.o
  CC      drivers/misc/eeprom/eeprom.mod.o
  CC      drivers/misc/eeprom/eeprom_93cx6.mod.o
  CC      drivers/misc/eeprom/eeprom_93xx46.mod.o
  CC      drivers/misc/eeprom/idt_89hpesx.mod.o
building of '/nix/store/p6xicgx9q04169c9nybykg8kzjgkhwj5-linux-4.17.7.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/hf4xcxsicyr1zpvyv8q9603ajww251ym-VirtualBox-GuestAdditions-5.2.14-4.17.7.drv': 1 dependencies couldn't be built
error: build of '/nix/store/hf4xcxsicyr1zpvyv8q9603ajww251ym-VirtualBox-GuestAdditions-5.2.14-4.17.7.drv', '/nix/store/lwwb20y5ndbgdam9fxqpfxs5qy720h80-VirtualBox-GuestAdditions-5.2.14-4.14.56.drv' failed
```
