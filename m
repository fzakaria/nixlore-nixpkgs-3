From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] clamav: update to version 0.98.4 and run freshclam in daemon mode
Date: Mon, 01 Sep 2014 07:49:58 +0000
Message-ID: <3918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3918
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update from very outdated version 0.98.1 to version 0.98.4
- enable clamdtop binary
- run freshclam in daemon mode because running in foreground leads to a freshclam which is restarted over and over because freshclam quits after updating the signatures

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3918
base-commit: f5b4eacad609b43f5fcb4a88f0057ae8621d6c49
