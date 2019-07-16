From: "Danylo Hlynskyi" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Postgresql -> PostgreSQL
Date: Tue, 16 Jul 2019 12:09:06 +0000
Message-ID: <64899.patch.3a7b3dcb0872@nixpkgs.nixlore.dev>
In-Reply-To: <64899@nixpkgs.nixlore.dev>
References: <64899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64899/commits/3a7b3dcb087217534fb012bbe52c730f01f326fe
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Mario Rodas <marsam@users.noreply.github.com>
---
 nixos/modules/services/databases/postgresql.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/postgresql.xml b/nixos/modules/services/databases/postgresql.xml
index 5cfd1e9a48f8..49e8b412faf2 100644
--- a/nixos/modules/services/databases/postgresql.xml
+++ b/nixos/modules/services/databases/postgresql.xml
@@ -111,7 +111,7 @@ postgresql_11.pkgs.pg_partman        postgresql_11.pkgs.pgroonga
   <para>
    You can build custom Postgresql-with-plugins (to be used outside of NixOS) using
    function <literal>.withPackages</literal>. For example, creating a custom
-   Postgresql package in an overlay can look like:
+   PostgreSQL package in an overlay can look like:
 <programlisting>
 self: super: {
   postgresql_custom = self.postgresql_11.withPackages (ps: [
