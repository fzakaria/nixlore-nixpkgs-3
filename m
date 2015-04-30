From: "phile314" <phile314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell-uhc: New version with GHC 7.10 support.
Date: Thu, 30 Apr 2015 09:51:23 +0000
Message-ID: <7644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7644
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New version which fixes compile errors on GHC 7.10.

Requires a newer version of the hackage-packages than in current master. Version 83879a6daafac9b813284dff208597320f6b1717 from peti/nixpkgs or any hackage snapshot with uhc-util 0.1.5.5 and shuffle 0.1.3.3 is fine.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7644
base-commit: e580d75aaa3d2d305f5ee8c34191c8e8b81e3e9d
