From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] taglib_1_9, tomahawk:Remove unmaintained packages
Date: Sun, 27 Oct 2019 12:20:08 +0000
Message-ID: <72082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72082
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tomahawk has been marked unmaintained for a few years now: https://github.com/tomahawk-player/tomahawk/commit/c8389592488c07079f40e7edb9195cfabbc58740#diff-04c6e90faac2675aa89e2176d2eec7d8 and been broken on nixpkgs since 2018.

taglib_1_9 has a few vulnerabilities and was only used by tomahawk, therefore it's now also removed.
Neither package has any maintainers.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72082
base-commit: 4a7bb2872b8fd800d3b1f8f6dcc10890e54860e9
