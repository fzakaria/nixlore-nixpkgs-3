From: "AlexSKaye" <AlexSKaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing XTest headers needed for package build
Date: Mon, 20 Apr 2015 07:39:46 +0000
Message-ID: <7475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7475
X-GitHub-Login: AlexSKaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been packaging up various g15tools/g15daemon packages for my keyboard LCD. It's been fairly smooth sailing thus far (great tools!), but I've come across a missing X extension header needed to build the last one.

> checking X11/extensions/XTest.h usability... no
> checking X11/extensions/XTest.h presence... no
> checking for X11/extensions/XTest.h... no
> configure: error: "Xorg XTEST Extension devel headers could not be found. please install the devel package

I added `x11` in buildInputs, but I couldn't find XTest anywhere in the packages search. I only started using NixOS on Saturday, so apologies if I'm missing something obvious.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7475
