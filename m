From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xapian: 1.4.11 -> 1.4.12
Date: Tue, 06 Aug 2019 22:05:22 +0000
Message-ID: <66189.r271640365@nixpkgs.nixlore.dev>
In-Reply-To: <66189@nixpkgs.nixlore.dev>
References: <66189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66189#pullrequestreview-271640365
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
binaries seem to work

```
[69 built (1 failed), 727 copied (3985.0 MiB), 586.9 MiB DL]
error: build of '/nix/store/jnids4ya399haf9c1n3b0pvhhzzc5pga-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/66189
1 package are marked as broken and were skipped:
kiwix

62 package were build:
afew akregator alot appstream appstream-qt astroid denemo discover evince glom gmailieer gnome3.gnome-books gnome3.gnome-documents gnome3.sushi haskellPackages.notmuch kaddressbook kdeApplications.akonadi-import-wizard kdeApplications.akonadi-search kdeApplications.akonadiconsole kdeApplications.calendarsupport kdeApplications.eventviews kdeApplications.incidenceeditor kdeApplications.kalarm kdeApplications.kdepim-addons kdeApplications.kdepim-apps-libs kdeApplications.kdepim-runtime khelpcenter kmail kdeApplications.kmail-account-wizard kdeApplications.knotes kontact korganizer kdeApplications.libgravatar kdeApplications.libkdepim kdeApplications.libksieve kdeApplications.mailcommon kdeApplications.mailimporter kdeApplications.mbox-importer kdeApplications.messagelib kdeApplications.pim-data-exporter kdeApplications.pim-sieve-editor kdeApplications.pimcommon meteo mu muchsync neomutt notmuch notmuch-addrlookup pantheon.elementary-calculator pantheon.elementary-camera pantheon.elementary-code pantheon.elementary-greeter pantheon.elementary-photos pantheon.elementary-terminal pantheon.wingpanel-applications-menu pantheon.wingpanel-with-indicators python27Packages.notmuch python37Packages.notmuch recoll xapian xapian-omega zanshin
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
