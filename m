From: "Paul Joubert" <paul@trespaul.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] doc: use double asterisk for strong emphasis
Date: Wed, 23 Dec 2026 14:21:00 +0000
Message-ID: <606431.patch.9661b04fe548@nixpkgs.nixlore.dev>
In-Reply-To: <606431@nixpkgs.nixlore.dev>
References: <606431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606431/commits/9661b04fe548ca98d73569e5c70cb30b350598aa
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223142100.44GoxAoXL5ZEyjjxN7AmNmOSxtUX4pIhyzBj1nEvDkw@z>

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
 
