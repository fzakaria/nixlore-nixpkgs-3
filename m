From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gdk-pixbuf: check for writable $out/.., closes #2115
Date: Tue, 22 Apr 2014 15:50:25 +0000
Message-ID: <2349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2349
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note I've changed the loaders.cache path in order to not clutter /lib. I've only tested this with baobab. It runs with icons, the loaders.cache is created correctly and I've managed to start a nix-shell as user.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2349
base-commit: 7d1ddae58e465a1708967c9fee651c33819969c6
