From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] demo: make virtualbox more usable
Date: Mon, 05 Mar 2018 22:35:55 +0000
Message-ID: <36357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36357
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also disable upower on virtualbox

Fixes #36348.

###### Motivation for this change

This should give new users a better experience (no password entry for VirtualBox). It also fixes what I've described in #36348 where KDE tries to suspends and can't recover properly. All virtualbox images should be fine disabling powerManagement, leaving it to the host system.

If possible, it would be great to get these including in 18.03.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36357
base-commit: f5f71c08cdbf1f66b654a1321460b6a7d771c26a
