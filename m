From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sox: Patches for CVE-2014-8145
Date: Sun, 15 Feb 2015 08:15:06 +0000
Message-ID: <6351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6351
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found via RedHat bug 1174792.  It was not clear whether these address a
NULL dereference and a division by zero.

(Untested; I'll merge if it seems to work.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6351
base-commit: 2e4b5ba1eae6a07e5199c9216d5a2cff08b42357
