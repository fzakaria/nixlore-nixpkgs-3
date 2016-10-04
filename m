From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arduino: 1.6.9 -> 1.6.12
Date: Tue, 04 Oct 2016 08:25:23 +0000
Message-ID: <19211.c251325347@nixpkgs.nixlore.dev>
In-Reply-To: <19211@nixpkgs.nixlore.dev>
References: <19211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19211#issuecomment-251325347
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails for me:

```
...
untar-unzip-download:
      [get] Getting: https://github.com/arduino-libraries/Firmata/archive/2.5.3.zip
      [get] To: /tmp/nix-build-arduino-1.6.12.drv-0/Arduino-1.6.12-src/build/Firmata-2.5.3.zip
      [get] Error getting https://github.com/arduino-libraries/Firmata/archive/2.5.3.zip to /tmp/nix-build-arduino-1.6.12.drv-0/Arduino-1.6.12-src/build/Firmata-2.5.3.zip

untar-unzip-checksum:
     [echo] Testing checksum of "Firmata-2.5.3.zip"
 [checksum] Could not find file /tmp/nix-build-arduino-1.6.12.drv-0/Arduino-1.6.12-src/build/Firmata-2.5.3.zip to generate checksum for.

BUILD FAILED
/tmp/nix-build-arduino-1.6.12.drv-0/Arduino-1.6.12-src/build/build.xml:102: The following error occurred while executing this line:
/tmp/nix-build-arduino-1.6.12.drv-0/Arduino-1.6.12-src/build/build.xml:627: The following error occurred while executing this line:
/tmp/nix-build-arduino-1.6.12.drv-0/Arduino-1.6.12-src/build/build.xml:207: The following error occurred while executing this line:
/tmp/nix-build-arduino-1.6.12.drv-0/Arduino-1.6.12-src/build/build.xml:224: The following error occurred while executing this line:
/tmp/nix-build-arduino-1.6.12.drv-0/Arduino-1.6.12-src/build/build.xml:242: The following error occurred while executing this line:
/tmp/nix-build-arduino-1.6.12.drv-0/Arduino-1.6.12-src/build/build.xml:830: Could not find file /tmp/nix-build-arduino-1.6.12.drv-0/Arduino-1.6.12-src/build/Firmata-2.5.3.zip to generate checksum for.

Total time: 5 seconds
builder for ‘/nix/store/0w4dfnvcsvjzr63npfysk172znykjx9d-arduino-1.6.12.drv’ failed with exit code 1
error: build of ‘/nix/store/0w4dfnvcsvjzr63npfysk172znykjx9d-arduino-1.6.12.drv’ failed
```
