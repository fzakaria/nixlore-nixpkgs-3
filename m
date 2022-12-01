From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware-nonfree does not contain the ipw2200-firmware
Date: Thu, 01 Dec 2022 00:36:57 +0000
Message-ID: <12980.c1332950176@nixpkgs.nixlore.dev>
In-Reply-To: <12980@nixpkgs.nixlore.dev>
References: <12980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12980#issuecomment-1332950176
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ipw2100-1.3.fw` is also missing (Thinkpad T41)

It was packaged once https://github.com/NixOS/nixpkgs/commit/66e7ed0a89902b0d0614c1e687cc4bf0fd366f75 but then disappear from nixpkgs during some refactoring.

Same story like with `ipw2200` which already had been in nixpkgs since 2007 to 2012: https://github.com/NixOS/nixpkgs/commit/0fdace792d315983056c3a94874acff914bf7a46
