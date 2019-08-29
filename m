From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] twitter-color-emoji: init at 12.1.2
Date: Thu, 29 Aug 2019 15:32:10 +0000
Message-ID: <67701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67701
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I needed some free color emoji font for testing https://github.com/NixOS/nixpkgs/pull/67667. We only had Noto Color Emoji in nixpkgs – other fonts were either non-free (JoyPixels), or used fontconfig-incompatible SVG-in-OpenType format (Emoji One and TwEmoji).

- [x] Tested that this font renders properly
- Successfully built:
  - [x] python2Packages.nototools
  - [x] twitter-color-emoji (~30 min)
  - [x] noto-emoji-fonts (~10 min)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67701
base-commit: 484a541e7bb7ee8eea206be03f93957e0830ad99
