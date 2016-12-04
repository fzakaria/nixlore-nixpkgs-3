From: "savorocks" <savorocks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pavucontrol: no controls (no desktop-xmonad)
Date: Sun, 04 Dec 2016 00:52:46 +0000
Message-ID: <20829.c264676361@nixpkgs.nixlore.dev>
In-Reply-To: <20829@nixpkgs.nixlore.dev>
References: <20829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20829#issuecomment-264676361
X-GitHub-Login: savorocks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 I am using Breeze Dark theme. Deleting the gtk-3.0 directory solves this problem and it works fine until the gtk-3.0 directory is created again. Below is my settings.ini file (don't know what is causing the problem). Anyway, thanks for your help, maybe the solution is not ideal, but it works for me, as i don't use individual app volume controls at all, if i have to i lower/raise only the master volume, and I have keyboard shortcuts for that. If you (or anyone who sees this) have any clues what could solve the problem, you can tell me and I'll try it, but if not I can close this issue.

[Settings]
gtk-theme-name=Breeze-Dark
gtk-icon-theme-name=masalla-icon-theme-0.8-2
gtk-font-name=Sans 10
gtk-cursor-theme-name=Breeze
gtk-cursor-theme-size=0
gtk-toolbar-style=GTK_TOOLBAR_BOTH
gtk-toolbar-icon-size=GTK_ICON_SIZE_LARGE_TOOLBAR
gtk-button-images=1
gtk-menu-images=1
gtk-enable-event-sounds=1
gtk-enable-input-feedback-sounds=1
gtk-xft-antialias=1
gtk-xft-hinting=1
gtk-xft-hintstyle=hintslight
gtk-xft-rgba=rgb
