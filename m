From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gnome-encfs-manager: init at 1.8.15
Date: Mon, 02 Nov 2015 22:08:22 +0000
Message-ID: <10798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10798
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A Gnome EncFS GUI. It uses a deprecated version of libgee which made addition of a libgee-1 library alternative necessary. Fixed calls to gappsWrapHook and integrated libgee-1 into core/libgee/.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10798
base-commit: 75ee351e18d4ec71a8ceff5b5b9adf257b5bdcb0
