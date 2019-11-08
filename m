From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwebengine: add patch for CVE-2019-13720
Date: Fri, 08 Nov 2019 19:55:56 +0000
Message-ID: <72794.c551968683@nixpkgs.nixlore.dev>
In-Reply-To: <72794@nixpkgs.nixlore.dev>
References: <72794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72794#issuecomment-551968683
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-review report:

```
[117 built (3 failed), 1323 copied (9869.6 MiB), 2226.9 MiB DL]
error: build of '/nix/store/dc4v7ah4js6ilsf5xdp9bgqxgl2mj74c-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/72794
1 package are marked as broken and were skipped:
gopherclient

4 package failed to build:
spyder python38Packages.pyside2 python38Packages.pyside2-tools python38Packages.spyder

104 package were build:
akregator amarok anki calamares clipgrab digikam eagle falkon fcitx-engines.libpinyin freecad ghostwriter kaddressbook kde-cli-tools kdeApplications.akonadi-calendar kdeApplications.akonadi-contacts kdeApplications.akonadi-import-wizard kdeApplications.akonadiconsole kdeApplications.calendarsupport kdeApplications.eventviews kdeApplications.incidenceeditor kdeApplications.kalarm kdeApplications.kdepim-addons kdeApplications.kdepim-apps-libs kdeApplications.kdepim-runtime kgpg kmail kdeApplications.kmail-account-wizard kdeApplications.kmailtransport kdeApplications.knotes kdeApplications.konqueror kontact korganizer kdeApplications.libgravatar kdeApplications.libkdepim kdeApplications.libkgapi kdeApplications.libksieve kdeApplications.mailcommon kdeApplications.mailimporter kdeApplications.mbox-importer kdeApplications.messagelib kdeApplications.pim-data-exporter kdeApplications.pim-sieve-editor kdeApplications.pimcommon kdeplasma-addons kdev-php kdev-python kdevelop kdevelop-unwrapped kmenuedit ksysguard kwin-tiling plasma5.khotkeys plasma5.libksysguard luminanceHDR luxcorerender mendeley minizincide monero-gui multibootusb musescore nextcloud-client nmapsi4 otter-browser plasma-desktop plasma-vault plasma-workspace powerdevil systemsettings psi-plus python27Packages.foxdot python27Packages.pyqtwebengine python27Packages.pyside2 python27Packages.pyside2-tools python37Packages.foxdot python37Packages.pyqtwebengine python37Packages.pyside2 python37Packages.pyside2-tools python38Packages.foxdot python38Packages.pyqtwebengine qmapshack qolibri qsyncthingtray qt5Full qt5.qtwebengine qt5.qtwebview qutebrowser radare2-cutter rssguard rstudio rstudioWrapper seafile-client skrooge sonic-pi supercollider supercollider_scel syncthingtray teamspeak_client toggldesktop trojita vnote wacomtablet webmacs zanshin zoom-us
```

The spyder failure is pre-existing in current master.

Aside from that - is there an alternative link/resource we could provide in the comment? The currently provided one requires a login.
