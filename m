From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix midori; was building but not working.
Date: Sun, 24 May 2015 20:15:35 +0000
Message-ID: <7975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7975
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two fixes:
1. The URL used was now giving a 404 error. This fix was cherry-picked from `master`.
2. A missing _buildInput_ (as far as I can understand) was making the wrapped executable wrapping with a path to another schema path.

`master` might need the second fix added to it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7975
base-commit: 8115e8cff5741d404066c8cca30d6ec6054c9844
