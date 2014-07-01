From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] add pyqt5
Date: Tue, 01 Jul 2014 14:59:30 +0000
Message-ID: <3152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3152
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyqt5 require latest sip to build.
[1] I can only get pyqt4 build with sip-4.16.1 by using configure-ng.py, 
[2] then pykde4 won't work.

[1 ]https://aur.archlinux.org/packages/pyqt4dev/
[2] https://bugs.kde.org/show_bug.cgi?id=327633

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3152
base-commit: 8f33899dd220f3247496c96394dd49f76fe9c2ee
