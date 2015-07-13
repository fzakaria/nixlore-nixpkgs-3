From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] charybdis service: fix preStart script
Date: Mon, 13 Jul 2015 13:19:35 +0000
Message-ID: <8798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8798
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this patch, it was not possible to change Charybdis's state directory, user, or group.  

The patch was _not tested_ by me.

cc @Lassulus

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8798
base-commit: 28937de1cef5523942e367a7c6fccf92ce1299b4
