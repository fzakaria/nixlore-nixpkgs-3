From: "mstrm" <mstrm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] clamav: Use freshclam.conf defined by clamav-updater module if enabled
Date: Tue, 29 Sep 2015 20:33:10 +0000
Message-ID: <10139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10139
X-GitHub-Login: mstrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

clamav dosen't work at all without a freshclam.conf file (running clamscan complains about missing files, then reports zero files scanned). clamav-updater defines one, so if it's enabled then it should be used.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10139
base-commit: 0f5bbe588fab7e8439f2259c3102f2296d6483f9
