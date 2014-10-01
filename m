From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] new: rtorrentGit
Date: Wed, 01 Oct 2014 21:00:48 +0000
Message-ID: <4360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4360
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add latest git of libtorrent and rtorrent which contains numerous C++11 changes and configuration syntax changes.  Also adds patch to rtorrent enabling support for colors.

Updated rTorrent Config File Example:
https://github.com/codyopel/dotfiles/blob/master/dotfiles/rtorrent.rc

Color Patch Details:
https://github.com/Chlorm/chlorm_overlay/blob/master/net-p2p/rtorrent/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4360
base-commit: 1f284665fa0fd944d331d844f3e3a10ef351a876
