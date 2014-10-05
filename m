From: "silverhook" <silverhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Document `allowUnfreePredicate` in NixPkgs manual
Date: Sun, 05 Oct 2014 22:32:55 +0000
Message-ID: <4389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4389
X-GitHub-Login: silverhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As requested in (and around):

https://github.com/NixOS/nixpkgs/issues/2188#issuecomment-57944606

I’m opening a new issue in order for the NixOS manual to be extended to include how `allowUnfree` and `allowUnfreePredicate` should be used.

Currently the manual only states how to enable `allowUnfree` for all packages, but completely omits the existence of `allowUnfreePredicate`. Adding the latter to the manual, would be very useful for anyone who might want more control over which unfree packages there are on their system and/or NixOS in general.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4389
