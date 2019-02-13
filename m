From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: armv7l images are unable to run nixos-rebuild, nix, etc.
Date: Wed, 13 Feb 2019 14:20:24 +0000
Message-ID: <51798.c463215961@nixpkgs.nixlore.dev>
In-Reply-To: <51798@nixpkgs.nixlore.dev>
References: <51798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51798#issuecomment-463215961
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (But I am also a little confused. How did this ever work to build the armv7 images??)

[It previously wasn't using lkl, but debugfs](https://github.com/NixOS/nixpkgs/pull/52760), hmmm, this would be an annoyance if there was a regression on an unsupported, but working, platform like armv7l; it's harder to work on, test, and fix.
