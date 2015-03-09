From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Some fixes for primus and its support in Steam
Date: Mon, 09 Mar 2015 20:04:58 +0000
Message-ID: <6733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6733
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This:
1. Fixes LD_LIBRARY_PATH with primus
2. Removes old workaround: the fix (http://cgit.freedesktop.org/xorg/xserver/commit/glx?id=96a28e9c914d7ae9b269f73a27b99cbd3c465ac8) is in our XOrg. Tested and works for me.
3. Adds an option for steam chroot to include primusrun.

Travis check.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6733
base-commit: 84ab38528b644f311fb255ccbed1370e05b6e5ed
