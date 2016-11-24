From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE 5 applications do not have menu icons
Date: Thu, 24 Nov 2016 21:32:54 +0000
Message-ID: <20696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20696
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to run kdenlive from NixOS 16.09, and it does not have most of the icons. The same happens to kcalc, so I guess it is a general KDE5 application problem.

I enabled desktopManager.kde5.enable in nixos, and that has not given any improvement. I'm not using KDE 5 as desktopmanager, though. I just run the dwm window manager.

I guess there is one package missing somewhere (system profile, the kde5 wrapper, ...) but I don't know which one. Any idea?

cc @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20696
