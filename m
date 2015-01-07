From: "j-keck" <jhypenkeck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc: use postgresql94
Date: Wed, 07 Jan 2015 12:26:03 +0000
Message-ID: <5620.patch.3ced0d94acbb@nixpkgs.nixlore.dev>
In-Reply-To: <5620@nixpkgs.nixlore.dev>
References: <5620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5620/commits/3ced0d94acbb5702ee2907117f6b0d4210ef7f9d
X-GitHub-Login: j-keck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update postgresql module doc to use postgresql94 (was postgresql93)
---
 nixos/modules/services/databases/postgresql.xml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/databases/postgresql.xml b/nixos/modules/services/databases/postgresql.xml
index e98b431bd60a..a98026942959 100644
--- a/nixos/modules/services/databases/postgresql.xml
+++ b/nixos/modules/services/databases/postgresql.xml
@@ -24,11 +24,11 @@
 
 <programlisting>
 services.postgresql.enable = true;
-services.postgresql.package = pkgs.postgresql93;
+services.postgresql.package = pkgs.postgresql94;
 </programlisting>
 
 Note that you are required to specify the desired version of
-PostgreSQL (e.g. <literal>pkgs.postgresql93</literal>). Since
+PostgreSQL (e.g. <literal>pkgs.postgresql94</literal>). Since
 upgrading your PostgreSQL version requires a database dump and reload
 (see below), NixOS cannot provide a default value for
 <option>services.postgresql.package</option> such as the most recent
