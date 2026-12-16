From: "Paul Joubert" <paul@trespaul.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/20] doc: use `**` for strong emphasis
Date: Wed, 16 Dec 2026 21:41:33 +0000
Message-ID: <603420.patch.6ee997d630a0@nixpkgs.nixlore.dev>
In-Reply-To: <603420@nixpkgs.nixlore.dev>
References: <603420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603420/commits/6ee997d630a02b08d8bd6c2550d5b53b9e4fe79a
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216214133.Mu5l0DNPSkKVu7yq0aSUKW7WXroixVqx7h3QJB9lSYc@z>

---
 nixos/modules/services/databases/postgresql.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
index d988347b2590..66ab33b8adac 100644
--- a/nixos/modules/services/databases/postgresql.md
+++ b/nixos/modules/services/databases/postgresql.md
@@ -516,8 +516,8 @@ See also {manpage}`systemd.unit(5)`.
 
 It's also possible to wait for `postgresql.service` instead, however that has a slightly different meaning:
 
-- `postgresql.service` is `active` if the database is __at least__ in read-only mode.
-- `postgresql.target` is `active` if the database is either in __read-write__ mode or a standby server.
+- `postgresql.service` is `active` if the database is **at least** in read-only mode.
+- `postgresql.target` is `active` if the database is either in **read-write** mode or a standby server.
 
 This is implemented by making `postgresql.target` wait for `postgresql-setup.service` which waits for the database to be fully up and applies the changes necessary for `ensureUsers`.
 
