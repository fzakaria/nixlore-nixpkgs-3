From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] curl: Update to 7.38.0. (Fixes two CVEs.)
Date: Fri, 19 Sep 2014 07:52:23 +0000
Message-ID: <4161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4161
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2014-3620 and CVE-2014-3613.

Caused a bunch of rebuilds on my system, but things seem to still work.

If anyone wants to update the release branches without switching to a new version, it looks like there are patches at http://curl.haxx.se/docs/security.html

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4161
base-commit: 64c156d1987ca2012275384f2d9e1cdfbf7c1a7f
