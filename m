From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Removed HTTP < 2.5 as they do not build with the current haskell-platform
Date: Mon, 03 Feb 2014 10:12:20 +0000
Message-ID: <1666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1666
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For older releases of the haskell-platform these versions are now called directly. That way we list only versions of HTTP that can actually be installed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1666
base-commit: 9dd9e52c0c1df132977d648ab15da9c01672891b
