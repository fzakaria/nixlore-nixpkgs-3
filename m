From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (Installation media) Bootloader artwork refresh
Date: Sun, 04 Feb 2018 05:05:16 +0000
Message-ID: <33686.c362881376@nixpkgs.nixlore.dev>
In-Reply-To: <33686@nixpkgs.nixlore.dev>
References: <33686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33686#issuecomment-362881376
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*Update ♯2*

 * added grub2 support.
 * added grub2 theme.

* * *

Grub theme has been made. There is also support into the module to *not* use the theme and instead use a simpler background and text menu, as is currently used by default when using grub2.

The grub2 theme engine cannot render with subpixels, which is why the text is... not that great. Though the text rendering isn't the best, having the ability to render bigger text is a great help for Higher DPI devices.

Next tasks:

  * ~~Ensure it all works using the existing tests.~~ Tests `<nixpkgs/nixos/tests/boot.nix>` ran successfully.
  * Real-world tests (Test on all my machines)
