From: "lprndn" <lprndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Orange Pi One - ARM install.
Date: Tue, 19 Sep 2017 15:56:23 +0000
Message-ID: <29569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29569
X-GitHub-Login: lprndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

Currently, I'm trying to install Nixos on an ARM board, an Orange Pi One exactly, but I'm having trouble with the ethernet port. I'm using it headless so it's kind of complicated to know where exactly it's not working so I'm searching for eventual hints.

I'm using the sd-image-armv7l-multiplatform image available thanks to dezgeg and as far as I know it should actually work for Allwiner boards but despite multiple tries, my ethernet port seems to be unavailable. During by best attempts, it blinks during what I suppose is the boot process before shutting down a few seconds and finally staying full light on. When looking at the sd card afterward, the image seems to work as the NIXOS_SD partition is populated.

I saw somewhere @samueldr made it work on a Orange Pi PC. What was your magic word? Maybe @dezgeg has a idea?

Thank you,

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29569
