From: "lennartcl" <lennartcl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lftp: use a download location that keeps old versions around
Date: Wed, 01 May 2013 09:01:29 +0000
Message-ID: <493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493
X-GitHub-Login: lennartcl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This changes the mirror for LFTP from ftp://ftp.cs.tu-berlin.de/pub/net/ftp/lftp/ to ftp://ftp.tuwien.ac.at/infosys/browsers/ftp/lftp/. The old mirror only had the latest version of lftp and would break every time a new version was released.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/493
base-commit: b8eaa5d3eb7e23628c3856e3ee4d302e6fe8ee97
