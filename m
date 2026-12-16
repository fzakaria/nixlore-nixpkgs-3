From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb_1011: 10.11.19 -> 10.11.20, mariadb_114: 11.4.13 -> 11.4.14, mariadb_118: 11.8.9 -> 11.8.10
Date: Wed, 16 Dec 2026 16:25:10 +0000
Message-ID: <598367.r6375499119@nixpkgs.nixlore.dev>
In-Reply-To: <598367@nixpkgs.nixlore.dev>
References: <598367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598367#pullrequestreview-6375499119
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good.

### `aarch64-linux`

  ⏩ 1 package marked as broken and skipped:

- nanomq

  ❌ 6 packages failed to build:

- ecapture
- linuxKernel.packages.linux_6_1.ecapture
- linuxKernel.packages.linux_6_12.ecapture
- linuxPackages.ecapture (linuxKernel.packages.linux_6_18.ecapture)
- linuxKernel.packages.linux_6_6.ecapture
- linuxPackages_latest.ecapture (linuxKernel.packages.linux_7_3.ecapture)

  ✅ 3 tests built:

- nixosTests.mysql.mariadb_1011
- nixosTests.mysql.mariadb_114
- nixosTests.mysql.mariadb_118

  ✅ 60 packages built:

- amarok
- automysqlbackup
- kdePackages.akonadi
- kdePackages.akonadi-calendar
- kdePackages.akonadi-calendar-tools
- kdePackages.akonadi-contacts
- kdePackages.akonadi-import-wizard
- kdePackages.akonadi-mime
- kdePackages.akonadi-search
- kdePackages.akonadiconsole
- kdePackages.akregator
- kdePackages.calendarsupport
- kdePackages.eventviews
- kdePackages.grantlee-editor
- kdePackages.incidenceeditor
- kdePackages.kaddressbook
- kdePackages.kalarm
- kdePackages.kdepim-addons
- kdePackages.kdepim-runtime
- kdePackages.kgpg
- kdePackages.kleopatra
- kdePackages.kmail
- kdePackages.kmail-account-wizard
- kdePackages.kontact
- kdePackages.korganizer
- kdePackages.libgravatar
- kdePackages.libksieve
- kdePackages.mailcommon
- kdePackages.mailimporter
- kdePackages.mbox-importer
- kdePackages.merkuro
- kdePackages.messagelib
- kdePackages.pim-data-exporter
- kdePackages.pim-sieve-editor
- kdePackages.pimcommon
- kdePackages.zanshin
- kmymoney
- lua51Packages.luadbi-mysql
- lua52Packages.luadbi-mysql
- lua53Packages.luadbi-mysql
- lua54Packages.luadbi-mysql
- lua55Packages.luadbi-mysql
- luajitPackages.luadbi-mysql
- mariadb (mariadb_114)
- mariadb-embedded
- mariadb_1011
- mariadb_118
- ocamlPackages.caqti-driver-mariadb (ocamlPackages_latest.caqti-driver-mariadb)
- ocamlPackages.mariadb (ocamlPackages_latest.mariadb)
- ocsp-server
- pam_mysql
- perlPackages.MySQLDiff (perl5Packages.MySQLDiff)
- sbclPackages.cl-mysql
- sbclPackages.dbd-mysql
- shmig
- snipe-it
- sogo
- sope
- tango-database
- zoneminder

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
