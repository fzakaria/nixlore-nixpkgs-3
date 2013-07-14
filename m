From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libxcb: enable XKB extension
Date: Sun, 14 Jul 2013 19:30:53 +0000
Message-ID: <754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/754
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SDDM, a display manager that I'm trying to package, depends on this.
I've rebuilt a minimal KDE system with this and I've not had any issues.

WARNING: This causes lots of rebuilds.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/754
base-commit: a895082e5663211dcf0d251b7da92915c7871993
