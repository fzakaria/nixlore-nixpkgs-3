From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can we deprecate pyyaml_3?
Date: Thu, 12 Sep 2019 14:58:18 +0000
Message-ID: <68587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68587
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/68481 the pinned pyyaml_3 was removed since the package works now with the current version.

It is still used in other packages. Check if it is still needed.

https://github.com/NixOS/nixpkgs/search?q=pyyaml_3&unscoped_q=pyyaml_3

When no package needs it anymore, wen can deprecate pyyaml_3.

cc maintainers @HaoZeke @muflax

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68587
