From: "pedropombeiro" <pedropombeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt5.full package not installable on macOS due to dependency on bluez by qtconnectivity
Date: Sat, 16 Feb 2019 09:47:30 +0000
Message-ID: <55892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55892
X-GitHub-Login: pedropombeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just getting started with nix, and came across a problem installing `qt5.full` on macOS, caused by this line:

https://github.com/NixOS/nixpkgs/blob/6dce69e47536568700951a71e417a9c93f8c9448/pkgs/development/libraries/qt-5/modules/qtconnectivity.nix#L6

This problem was already mentioned in https://github.com/NixOS/nixpkgs/issues/52434, but that issue was closed without the underlying problem being fixed. I believe that if `qt5.full` is marked as installable on macOS then it should be able to complete installation and not depend on any Linux-only packages.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55892
