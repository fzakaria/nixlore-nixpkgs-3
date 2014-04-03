From: "vizanto" <vizanto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/31] SmartOS fixes, and some new packages.
Date: Thu, 03 Apr 2014 17:17:01 +0000
Message-ID: <2117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2117
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had to change stdenv/generic/setup.sh - or patch every package using configure and libtool.
Hopefully these changes are acceptable to the community.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2117
base-commit: 99b0271712e3258427c802d006bd8a32e9a8bd7a
