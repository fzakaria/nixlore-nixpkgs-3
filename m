From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fixes to the travis script
Date: Tue, 23 Sep 2014 12:32:20 +0000
Message-ID: <4229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4229
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Build 4 jobs at a time (might help with the timeout)
- Be quiet with pip (should make the output more readable)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4229
base-commit: 9f057131f1e6c6510d7fca70276bfcf798f86097
