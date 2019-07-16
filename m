From: "Danylo Hlynskyi" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Postgresql -> PostgreSQL
Date: Tue, 16 Jul 2019 12:09:05 +0000
Message-ID: <64899.patch.799691e5e99d@nixpkgs.nixlore.dev>
In-Reply-To: <64899@nixpkgs.nixlore.dev>
References: <64899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64899/commits/799691e5e99d2478936a2b7341aabbceeda773b1
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Mario Rodas <marsam@users.noreply.github.com>
---
 nixos/modules/services/databases/postgresql.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/postgresql.xml b/nixos/modules/services/databases/postgresql.xml
index 7050aaed8223..5cfd1e9a48f8 100644
--- a/nixos/modules/services/databases/postgresql.xml
+++ b/nixos/modules/services/databases/postgresql.xml
@@ -78,7 +78,7 @@ Type "help" for help.
   <title>Plugins</title>
 
   <para>
-   Plugins collection for each Postgresql version can be accessed with
+   Plugins collection for each PostgreSQL version can be accessed with
    <literal>.pkgs</literal>. For example, for
    <literal>pkgs.postgresql_11</literal> package it's plugin collection is
    accessed by <literal>pkgs.postgresql_11.pkgs</literal>:
