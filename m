From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Add support for building on Mac OS X 10.10 (Yosemite)
Date: Thu, 08 Jan 2015 21:09:14 +0000
Message-ID: <5648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5648
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These changes are unfortunately rather numerous, but they are nearly all of the remaining fixes necessary to enable building on both 10.9 and 10.10 (I have tested building several hundred packages on both platforms).  Please review as much as you are able to, as it's possible that unintentional and unnecessary changes may have made it past my review.

Pinging @peti @shlevy @edolstra @joelteon @gridaphobe @copumpkin.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5648
base-commit: 597393052c60769f17a7d820f6d8f958ad7083e0
