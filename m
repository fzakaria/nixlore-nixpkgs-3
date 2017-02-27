From: "shanemikel" <shanemikel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Upgrading replaced ghc-with-packages with ghc
Date: Mon, 27 Feb 2017 12:35:41 +0000
Message-ID: <23237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23237
X-GitHub-Login: shanemikel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was a little surprised tonight to see that doing a `nix-channel --update` and `nix-env --upgrade` replaced my ghc 8.0.1 "with-packages" environment with the vanilla ghc 8.0.2.

**Not a big problem**, and I don't have time to investigate ATM, but it doesn't seem like the "right" behavior.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23237
