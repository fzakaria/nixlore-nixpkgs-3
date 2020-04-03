From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/20] peertube: init at 1.2.0
Date: Fri, 03 Apr 2020 13:52:28 +0000
Message-ID: <84189.patch.b3d29bfdc490@nixpkgs.nixlore.dev>
In-Reply-To: <84189@nixpkgs.nixlore.dev>
References: <84189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84189/commits/b3d29bfdc4904e2c536a91b91411cbfaf0f1700f
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All credit goes to

    https://github.com/nix-community/nur-combined/tree/master/repos/immae/pkgs/webapps/peertube

which means to Immae.

Code was only changed for minor stylistic purposes.

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/servers/peertube/default.nix             |   156 +
 pkgs/servers/peertube/ldap.patch              |   542 +
 pkgs/servers/peertube/ldap_yarn.patch         |   278 +
 pkgs/servers/peertube/peertube.json           |    15 +
 pkgs/servers/peertube/sendmail.patch          |   121 +
 pkgs/servers/peertube/yarn-packages.nix       | 11552 ++++++++++++++++
 pkgs/servers/peertube/yarn_fix_bluebird.patch |    53 +
 .../peertube/yarn_fix_bluebird_ldap.patch     |    53 +
 8 files changed, 12770 insertions(+)
 create mode 100644 pkgs/servers/peertube/default.nix
 create mode 100644 pkgs/servers/peertube/ldap.patch
 create mode 100644 pkgs/servers/peertube/ldap_yarn.patch
 create mode 100644 pkgs/servers/peertube/peertube.json
 create mode 100644 pkgs/servers/peertube/sendmail.patch
 create mode 100644 pkgs/servers/peertube/yarn-packages.nix
 create mode 100644 pkgs/servers/peertube/yarn_fix_bluebird.patch
 create mode 100644 pkgs/servers/peertube/yarn_fix_bluebird_ldap.patch

[nixlore: this patch is 434821 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/peertube/default.nix b/pkgs/servers/peertube/default.nix
diff --git a/pkgs/servers/peertube/ldap.patch b/pkgs/servers/peertube/ldap.patch
diff --git a/pkgs/servers/peertube/ldap_yarn.patch b/pkgs/servers/peertube/ldap_yarn.patch
diff --git a/pkgs/servers/peertube/peertube.json b/pkgs/servers/peertube/peertube.json
diff --git a/pkgs/servers/peertube/sendmail.patch b/pkgs/servers/peertube/sendmail.patch
diff --git a/pkgs/servers/peertube/yarn-packages.nix b/pkgs/servers/peertube/yarn-packages.nix
diff --git a/pkgs/servers/peertube/yarn_fix_bluebird.patch b/pkgs/servers/peertube/yarn_fix_bluebird.patch
diff --git a/pkgs/servers/peertube/yarn_fix_bluebird_ldap.patch b/pkgs/servers/peertube/yarn_fix_bluebird_ldap.patch

The whole patch: https://github.com/NixOS/nixpkgs/commit/b3d29bfdc4904e2c536a91b91411cbfaf0f1700f.patch
