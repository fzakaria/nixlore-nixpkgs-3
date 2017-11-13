From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] quartz-wm: fix building
Date: Mon, 13 Nov 2017 06:44:21 +0000
Message-ID: <31590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31590
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change


The quartz-wm was relying on impurities to build correctly. These changes seem to have fixed it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31590
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
