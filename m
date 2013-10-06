From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefox: add an option to build with debugging enabled.
Date: Sun, 06 Oct 2013 04:38:26 +0000
Message-ID: <1048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1048
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was useful in filing a [bug report](https://bugzilla.mozilla.org/show_bug.cgi?id=923889) so I thought I'd share.

Would it be better to change the derivation names from "firefox" to "firefox-debug", "xulrunner" to "xulrunner-debug", etc, when this is enabled?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1048
base-commit: 9db68de9e616bbc64182847eae79a398ccc3e885
