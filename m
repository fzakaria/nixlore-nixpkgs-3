From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bumblebee fails to build due to xorg.conf.d/10-evdev.conf collision
Date: Fri, 04 Dec 2015 21:55:53 +0000
Message-ID: <11396.c162092771@nixpkgs.nixlore.dev>
In-Reply-To: <11396@nixpkgs.nixlore.dev>
References: <11396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11396#issuecomment-162092771
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by https://github.com/NixOS/nixpkgs/commit/95629cf6f83cee1b8200f6fd408a206ea4e858b1 . I did lots of other fixes to, e.g. we don't have separate `optirun` and `optirun32` now for those who use them, and have nouveau support!
