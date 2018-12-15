From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fix lldb on macOS
Date: Sat, 15 Dec 2018 18:17:04 +0000
Message-ID: <52254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52254
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixes #47886

Gets the install_name set correctly for lldb.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/52254
base-commit: ddd0570617c5ec408edd272fd7cbc757f6d5d2be
