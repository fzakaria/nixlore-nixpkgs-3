From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: 5.1.0 -> 5.2.0
Date: Sun, 07 Apr 2019 09:51:44 +0000
Message-ID: <59031.c480575538@nixpkgs.nixlore.dev>
In-Reply-To: <59031@nixpkgs.nixlore.dev>
References: <59031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59031#issuecomment-480575538
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More specifics:

```
https://github.com/NixOS/nixpkgs/pull/59031
3 package are marked as broken and were skipped:
firefox-esr-52-unwrapped firefoxPackages.firefox-esr-52 firefoxPackages.icecat-52

52 package failed to build:
akonadi akregator chatzilla conkeror-unwrapped firefox-esr-60-unwrapped xulrunner icecat-unwrapped icedtea_web kaddressbook kdeApplications.akonadi-calendar kdeApplications.akonadi-contacts kdeApplications.akonadi-import-wizard kdeApplications.akonadi-mime kdeApplications.akonadi-notes kdeApplications.akonadi-search kdeApplications.akonadiconsole kdeApplications.calendarsupport kdeApplications.eventviews kdeApplications.incidenceeditor kdeApplications.kalarm kdeApplications.kalarmcal kdeApplications.kdepim-addons kdeApplications.kdepim-apps-libs kdeApplications.kdepim-runtime kgpg kmail kdeApplications.kmail-account-wizard kdeApplications.kmailtransport kontact korganizer kdeApplications.libgravatar kdeApplications.libkdepim kdeApplications.libksieve kdeApplications.mailcommon kdeApplications.mailimporter kdeApplications.mbox-importer kdeApplications.messagelib kdeApplications.pim-data-exporter kdeApplications.pim-sieve-editor kdeApplications.pimcommon kmymoney libreoffice-fresh libreoffice-fresh-unwrapped lispPackages.cl-mysql lispPackages.dbd-mysql mysql mozplugger slimerjs snabb thunderbird zanshin zoneminder

24 package were build:
bareos blender ceph clickhouse tor-browser-unwrapped firefoxPackages.tor-browser-7-5 gnash jemalloc libceph lua51Packages.luadbi luaPackages.luadbi lua53Packages.luadbi luajitPackages.luadbi lwan maxscale neovim-qt neovim-unwrapped openvdb prosody rethinkdb rspamd rsyslog sambaFull shmig
```
