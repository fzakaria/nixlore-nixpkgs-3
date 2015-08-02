From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] elfutils: upgrade to 0.163 due to vague unspecified security issues mentioned by upstream
Date: Sun, 02 Aug 2015 00:36:08 +0000
Message-ID: <9084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9084
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see e.g. FEDORA-2015-11380

Also removed `CVE-2014-0172.patch` as this seems to be fixed since 0.160

This being a bit of a version bump, perhaps some of the interested parties in this package should check it actually works for them - I've only given it cursory checks.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9084
base-commit: 479a43cf74bc37267dbb7e57931e7e745b2aa061
