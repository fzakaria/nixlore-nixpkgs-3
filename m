From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grantlee: 5.1.0 -> 5.2.0
Date: Tue, 07 Apr 2020 16:21:30 +0000
Message-ID: <84621.c610484870@nixpkgs.nixlore.dev>
In-Reply-To: <84621@nixpkgs.nixlore.dev>
References: <84621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84621#issuecomment-610484870
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran nix-review:

```
https://github.com/NixOS/nixpkgs/pull/84621
2 package marked as broken and skipped:
evilvte pinboard-notes-backup

1 package failed to build:
subsurface

51 package built:
akregator cutelyst digikam grantlee5 kaddressbook kdeApplications.akonadi-calendar kdeApplications.akonadi-contacts kdeApplications.akonadi-import-wizard kdeApplications.akonadiconsole kdeApplications.calendarsupport kdeApplications.eventviews kdeApplications.grantleetheme kdeApplications.incidenceeditor kdeApplications.kalarm kdeApplications.kalarmcal kdeApplications.kcalutils kdeApplications.kdepim-addons kdeApplications.kdepim-apps-libs kdeApplications.kdepim-runtime kdeApplications.kgpg kdeApplications.khelpcenter kdeApplications.kidentitymanagement kdeApplications.kleopatra kdeApplications.kmail kdeApplications.kmail-account-wizard kdeApplications.knotes kdeApplications.kontact kdeApplications.korganizer kdeApplications.kpimtextedit kdeApplications.ktnef kdeApplications.libgravatar kdeApplications.libkdepim kdeApplications.libkleo kdeApplications.libksieve kdeApplications.mailcommon kdeApplications.mailimporter kdeApplications.mbox-importer kdeApplications.messagelib kdeApplications.pim-data-exporter kdeApplications.pim-sieve-editor kdeApplications.pimcommon kdeApplications.rocs kdev-php kdev-python kdevelop kdevelop-unwrapped kmymoney skrooge trojita virtlyst zanshin
```

The subsuface build failure is not new, it fails with the same error on master.
