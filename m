From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kernel: enable support for brcmfmac driver
Date: Sun, 20 Sep 2015 22:06:38 +0000
Message-ID: <9969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9969
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables a couple options necessary for the brcmfmac wireless
driver.

With this commit, wireless will work on mid-2015 MacBook Pros with the
default kernel configuration in NixOS.

For more details about this driver, see:
https://wireless.wiki.kernel.org/en/users/Drivers/brcm80211#brcmfmac

Fixes #9948

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9969
base-commit: 4cbed031e366f122a5405569b3a747059574c798
