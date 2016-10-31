From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot make Qt 5 applications look like GTK applications
Date: Mon, 31 Oct 2016 15:13:01 +0000
Message-ID: <20017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20017
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm using Xfce in NixOS, and I see that KDE 5 applications (e.g. Kwrite) do not respect the theme selected in the Xfce appearance settings. I have found [this section in the manual](http://nixos.org/nixos/manual/#idm140737316398704) which does not help, because the package `qt5.qtbase.gtk` does not exist.

## Technical details

* System: Recent NixOS 16.09

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20017
