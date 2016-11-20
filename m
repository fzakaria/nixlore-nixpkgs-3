From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qtwebengine can crash with nouveau graphics card
Date: Sun, 20 Nov 2016 18:10:55 +0000
Message-ID: <20580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20580
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

QtWebEngine has an issue with Nouveau graphics cards. This patch disables OpenGL for such cards.

https://build.opensuse.org/package/view_file/KDE:Qt5/libqt5-qtwebengine/disable-gpu-when-using-nouveau-boo-1005323.diff?expand=1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20580
