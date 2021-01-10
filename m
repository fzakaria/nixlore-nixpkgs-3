From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Sun, 10 Jan 2021 18:19:00 +0000
Message-ID: <63720.c757520094@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-757520094
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drewrisinger Thanks, I tried updating, at it seems to boot without problems. I run headless, so can't say anything about the graphical side.

@r-burns Just my experience: I'm running unstable with USB boot, but I originally bootstrapped this installation from an SD card, and changed the settings to the USB boot later. Have you flashed the latest (2020-09-03) EEPROM firmware, that's required for the USB boot to work? (https://github.com/raspberrypi/rpi-eeprom/blob/master/firmware/release-notes.md#2020-09-14-promote-the-2020-09-03-release-to-be-the-default-eeprom-images)

Btw. I'm still running a modified build that includes this PR: https://github.com/NixOS/nixpkgs/pull/91295 that helps with the garbage accumulating in /boot. I wonder what will be its final destiny?
