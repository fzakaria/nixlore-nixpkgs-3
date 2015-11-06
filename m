From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xscreensaver: 5.33 -> 5.34
Date: Fri, 06 Nov 2015 16:00:48 +0000
Message-ID: <10845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10845
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fairly important update.  It allows for exploit of a locked system.
Changelog:
    Fixed a crash when hot-swapping monitors while locked.
    Fixed some incorrect output from xscreensaver-command -watch.
    Various OSX and iOS performance improvements.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10845
base-commit: d9cd10d3aa16c1836bdb3eecee0c508ab414bb87
