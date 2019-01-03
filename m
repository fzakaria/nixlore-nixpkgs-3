From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: extraSessionFilePackages should allow pure wayland sessions
Date: Thu, 03 Jan 2019 06:33:55 +0000
Message-ID: <53277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53277
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, if you try to do `services.xserver.displayManager.extraSessionFilePackages = [ pkgs.sway ];` it will fail because there's no `/share/xsessions` in sway. But there's `/share/wayland-sessions` instead.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53277
