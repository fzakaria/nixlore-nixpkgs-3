From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] Add Chrome's libpdf and pepper flash binary plugins
Date: Thu, 20 Feb 2014 14:46:40 +0000
Message-ID: <1798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1798
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two notes:
- I've added support for Chromium's update.sh script to download the RPMs for the stable channel as well (they are needed for the binary plugins). However, I've not added support for caching the SHA256 hashes of the RPMs, so they are downloaded every time the script is ran.
- pepperflash's version in nixpkgs is equivalent to the version of Chrome from where it was extracted (e.g. "pepperflash-33.0.1750.115", rather than the real version of the Adobe Flash plugin (12.0.0.70).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1798
base-commit: 1ccb3c07316084983a34507e8324df1a5c4c4bd4
