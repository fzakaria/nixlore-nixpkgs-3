From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: fix .desktop file name
Date: Mon, 13 Nov 2017 17:31:54 +0000
Message-ID: <23518.c343995172@nixpkgs.nixlore.dev>
In-Reply-To: <23518@nixpkgs.nixlore.dev>
References: <23518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23518#issuecomment-343995172
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here are two other hits, may be more relevant.  I don't have GUI access to the machine in question right now though, just SSH, so can't test extensively:
```
<r:0 j:0 ~/.config >
$ grep -i chromium plasma*
plasma-org.kde.plasma.desktop-appletsrc:launcherUrls=file:///run/current-system/sw/share/applications/firefox.desktop,file:///run/current-system/sw/share/applications/org.kde.konsole.desktop,file:///run/current-system/sw/share/applications/chromium.desktop,file:///run/current-system/sw/share/applications/gqview.desktop,file:///run/current-system/sw/share/applications/kde4/amarok.desktop,file:///run/current-system/sw/share/applications/gnucash.desktop,file:///run/current-system/sw/share/applications/calc.desktop,file:///run/current-system/sw/share/applications/writer.desktop,file:///run/current-system/sw/share/applications/org.kde.dolphin.desktop
plasmashellrc:History=chromium %U,dolphin %u,firefox %U,konsole,libreoffice --writer %U,libreoffice --calc %U,gnucash %f,amarok %U,gqview -r %F,gqview
grep: plasma-workspace: Is a directory
```
