From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hakyll: fix on GHC 7.10
Date: Sat, 04 Apr 2015 20:15:21 +0000
Message-ID: <7169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7169
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes Hakyll on GHC 7.10. I've sent a PR upstream. For detauls, see:
- https://github.com/jaspervdj/hakyll/pull/344
- https://github.com/jaspervdj/hakyll/issues/343

This depends on the fixes to Pandoc in https://github.com/NixOS/nixpkgs/pull/7168

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7169
base-commit: 4ebc94db5bc2bcc154e1248475ee6b73f944c545
