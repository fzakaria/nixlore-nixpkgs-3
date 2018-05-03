From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: 1.12.6 -> 1.12.8
Date: Thu, 03 May 2018 01:14:11 +0000
Message-ID: <39897.c386167325@nixpkgs.nixlore.dev>
In-Reply-To: <39897@nixpkgs.nixlore.dev>
References: <39897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39897#issuecomment-386167325
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39897&attempt_id=52810393-613e-40a8-bd5d-5bf9ee0487cc)

Attempted: dbus

Partial log (click to expand)
```
cannot build derivation '/nix/store/87893l5c88n5wysfr0a7l9drh6sr5440-gnu-efi-3.0.8.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/3mgymcp2cdgz6dna49a0szi6pjck29s7-intltool-0.51.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/c0cam7nrsc16avkgjbrcyab0yz6qxbpw-gnome-doc-utils-0.20.10.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/pcvy22ijnh4n6z16z8nibv6k73k36vw9-shadow-4.5.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/24p726d0hs0g92i9w538wnx669jpr3db-util-linux-2.32.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/13479g4cli3h6faqzqr02hz5fsp9bsgq-glib-2.56.0.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/r74hq1g8y2y1cxlqijgllmkqrh3c4spq-libSM-1.2.2.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/sc1p52xhpw29f0zl7hxcy6kdhfd2b2qv-systemd-238.drv': 42 dependencies couldn't be built
cannot build derivation '/nix/store/jqlgighhpk5xf9x8h7qii81ka5yf1mx6-dbus-1.12.8.drv': 8 dependencies couldn't be built
error: build of '/nix/store/jqlgighhpk5xf9x8h7qii81ka5yf1mx6-dbus-1.12.8.drv' failed
```
