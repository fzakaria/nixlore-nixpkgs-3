From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ati-drivers: fix aticonfig segmentation fault
Date: Fri, 13 Dec 2013 08:34:48 +0000
Message-ID: <1369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1369
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix aticonfig tool by setting libXinerama to LD_LIBRARY_PATH

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1369
base-commit: ed9ce850fd317e38295b7a441c580f9678b51ca6
