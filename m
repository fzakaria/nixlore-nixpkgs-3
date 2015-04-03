From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Fixes irrlicht and minetest to work with mesa > 10
Date: Fri, 03 Apr 2015 18:51:54 +0000
Message-ID: <7158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7158
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit fixes #7152 for me locally. 

I used the patch for irrlicht from here: https://github.com/gentoo/gentoo-portage-rsync-mirror/blob/master/dev-games/irrlicht/files/irrlicht-1.8.1-mesa-10.x.patch

I have built the changes against nixos-unstable, and I was able to run minetest without any problems!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7158
base-commit: 4b0e70f89a550cff131497dcf7f28a75e3d8ac53
