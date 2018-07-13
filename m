From: "tenten8401" <tenten8401@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cura "stable" should be called legacy, and Cura needs updating
Date: Fri, 13 Jul 2018 22:00:49 +0000
Message-ID: <43499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43499
X-GitHub-Login: tenten8401
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Cura "stable" should now be called Legacy, as the newer versions of Cura are the recommended version on Ultimaker's website, https://ultimaker.com/en/products/ultimaker-cura-software.
https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/misc/cura

I think it should be set to a separate package name, say `cura-legacy` that way cura legacy doesn't get installed over the latest cura because of the higher numbering system.

Also, it looks like the current Cura 3.3.1 is outdated, and should be replaced with Cura 3.4.1 (released 3 days ago)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43499
