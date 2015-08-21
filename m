From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xlockmore: clean configure flags and add Xinerama and DPMS support
Date: Fri, 21 Aug 2015 21:00:10 +0000
Message-ID: <9391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9391
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds DPMS and Xinerama support to xlockmore (it works better on several monitors and switches screens off by itself now). I've also cleaned flags because it isn't be able to link to anything that it can't find anyway, and added an ugly workaround for a configure script (which searches for some headers and libraries by itself using a big hard-coded list of paths + one (not more)  "extra" one which I provide). Purified its search paths, too.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9391
base-commit: a1d85fc261027bcae8e403115d21cd31a2b4dbb5
