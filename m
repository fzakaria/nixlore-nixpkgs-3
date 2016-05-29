From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fcgiwrap: fix build with systemd 230
Date: Sun, 29 May 2016 18:50:10 +0000
Message-ID: <15814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15814
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd 230 no longer has libsystemd-daemon as a separate entity from libsystemd.

Current build fails without this patch.
Tested on NixOS, build successful after patch.

Closes #15791.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15814
base-commit: bfefc54bc50af7fa59594b9690833a273cdc5542
