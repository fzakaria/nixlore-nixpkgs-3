From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xapian: 1.4.12 -> 1.4.13
Date: Sun, 27 Oct 2019 23:16:36 +0000
Message-ID: <72118.r307601282@nixpkgs.nixlore.dev>
In-Reply-To: <72118@nixpkgs.nixlore.dev>
References: <72118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72118#pullrequestreview-307601282
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
executables still seem to work

```
[71 built (1 failed), 171 copied (298.3 MiB), 69.3 MiB DL]
error: build of '/nix/store/gvxg2ps06c3507sd729ph114dppqx9av-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/72118
1 package are marked as broken and were skipped:
kiwix

67 package were build:
afew akregator alot appstream appstream-qt astroid denemo discover evince glom gmailieer gnome3.gnome-books gnome3.gnome-documents gnome3.sushi haskellPackages.notmuch kaddressbook kdeApplications.akonadi-import-wizard kdeApplications.akonadi-search kdeApplications.akonadiconsole kdeApplications.calendarsupport kdeApplications.eventviews kdeApplications.incidenceeditor kdeApplications.kalarm kdeApplications.kdepim-addons kdeApplications.kdepim-apps-libs kdeApplications.kdepim-runtime khelpcenter kmail kdeApplications.kmail-account-wizard kdeApplications.knotes kontact korganizer kdeApplications.libgravatar kdeApplications.libkdepim kdeApplications.libksieve kdeApplications.mailcommon kdeApplications.mailimporter kdeApplications.mbox-importer kdeApplications.messagelib kdeApplications.pim-data-exporter kdeApplications.pim-sieve-editor kdeApplications.pimcommon meteo mu muchsync neomutt notmuch notmuch-addrlookup pantheon.elementary-calculator pantheon.elementary-camera pantheon.elementary-code pantheon.elementary-greeter pantheon.elementary-photos pantheon.elementary-terminal pantheon.wingpanel-applications-menu pantheon.wingpanel-with-indicators python27Packages.notmuch python27Packages.xapian python37Packages.notmuch python37Packages.xapian python38Packages.alot python38Packages.notmuch python38Packages.xapian recoll xapian xapian-omega zanshin
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
