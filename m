From: "luzpaz" <luzpaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Migrate mixxx to Qt5 in version 2.1.6 or 2.2
Date: Tue, 08 Jan 2019 11:04:56 +0000
Message-ID: <53643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53643
X-GitHub-Login: luzpaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://mixxx.org/wiki/doku.php/compiling_on_linux#compiling_on_linux shows that v2.1.6 was migrated to Qt5 

https://github.com/mixxxdj/mixxx/releases/tag/release-2.1.6  
https://github.com/mixxxdj/mixxx/releases/tag/release-2.2.0  

pkg: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/audio/mixxx/default.nix

This would move another package away for Qt4: (https://github.com/NixOS/nixpkgs/issues/33248)

FYI, in the [upcoming 2.3 release](https://github.com/mixxxdj/mixxx/commit/302779da2d7a52906356971e3c050fc8b66cf4bb) VAMP will not be a required dependency.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53643
