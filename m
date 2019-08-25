From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Wayland Support
Date: Sun, 25 Aug 2019 18:50:12 +0000
Message-ID: <5071.c524654524@nixpkgs.nixlore.dev>
In-Reply-To: <5071@nixpkgs.nixlore.dev>
References: <5071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5071#issuecomment-524654524
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that:

* stable `firefox-wayland`
* unstable `firefox-wayland`

do not work (firefox never shows a window and is stuck) where as

* stable `firefox-wayland`
* stable `xwayland`
* unstable `sway`

does work.

Also I use `sway` unstable just because there's a "rendering" bug that's "fixed" (it still occur but is less painful) in it.
