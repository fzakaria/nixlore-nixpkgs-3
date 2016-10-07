From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arduino: 1.6.9 -> 1.6.12 (second try)
Date: Fri, 07 Oct 2016 21:58:01 +0000
Message-ID: <19335.c252371101@nixpkgs.nixlore.dev>
In-Reply-To: <19335@nixpkgs.nixlore.dev>
References: <19335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19335#issuecomment-252371101
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not ableto build this:

```
untar-unzip-download:
      [get] Getting: https://github.com/arduino-libraries/WiFi101-FirmwareUpdater-Plugin/releases/download/v0.8.0/WiFi101-Updater-ArduinoIDE-Plugin-0.8.0.zip
      [get] To: /tmp/nix-build-arduino-1.6.12.drv-0/Arduino-1.6.12-src/build/shared/WiFi101-Updater-ArduinoIDE-Plugin-0.8.0.zip
      [get] Error getting https://github.com/arduino-libraries/WiFi101-FirmwareUpdater-Plugin/releases/download/v0.8.0/WiFi101-Updater-ArduinoIDE-Plugin-0.8.0.zip to /tmp/nix-build-arduino-1.6.12.drv-0/Arduino-1.6.12-src/build/shared/WiFi101-Updater-ArduinoIDE-Plugin-0.8.0.zip

untar-unzip-checksum:
     [echo] Testing checksum of "shared/WiFi101-Updater-ArduinoIDE-Plugin-0.8.0.zip"
 [checksum] Could not find file /tmp/nix-build-arduino-1.6.12.drv-0/Arduino-1.6.12-src/build/shared/WiFi101-Updater-ArduinoIDE-Plugin-0.8.0.zip to generate checksum for.

BUILD FAILED
/tmp/nix-build-arduino-1.6.12.drv-0/Arduino-1.6.12-src/build/build.xml:102: The following error occurred while executing this line:
/tmp/nix-build-arduino-1.6.12.drv-0/Arduino-1.6.12-src/build/build.xml:627: The following error occurred while executing this line:
/tmp/nix-build-arduino-1.6.12.drv-0/Arduino-1.6.12-src/build/build.xml:210: The following error occurred while executing this line:
/tmp/nix-build-arduino-1.6.12.drv-0/Arduino-1.6.12-src/build/build.xml:830: Could not find file /tmp/nix-build-arduino-1.6.12.drv-0/Arduino-1.6.12-src/build/shared/WiFi101-Updater-ArduinoIDE-Plugin-0.8.0.zip to generate checksum for.

Total time: 2 seconds
builder for ‘/nix/store/gsncd51mrpbsfd1dxhw7f21f9v2ljhws-arduino-1.6.12.drv’ failed with exit code 1
error: build of ‘/nix/store/gsncd51mrpbsfd1dxhw7f21f9v2ljhws-arduino-1.6.12.drv’ failed
```
