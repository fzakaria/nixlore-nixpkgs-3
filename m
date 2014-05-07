From: "doublec" <doublec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Update xpra to 0.12.5
Date: Wed, 07 May 2014 12:57:27 +0000
Message-ID: <2556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2556
X-GitHub-Login: doublec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates xpra to latest stable release, 0.12.5. This required upgrading pygtk to 2.24.0 to fix a 100% CPU pegging bug while xpra server is running. The update to ffmpeg 2.2.2 is to fix memory leak warnings from xpra.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2556
base-commit: 8f5fea5ab01106f4043b0e2dbac07d10017c1c22
