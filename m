From: "ierton" <ierton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gimp: revert broken gimp-2.6 dependencies
Date: Wed, 22 Aug 2012 23:13:04 +0000
Message-ID: <114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114
X-GitHub-Login: ierton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch brings gimp-2.6 back to work. Looks like new gegl / babl are not compatible with it anymore. gimp-2.8 needs further investigations.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/114
base-commit: 270c7f2209618d3a55def6aafee5527bb4ad0b08
