From: "Lancelot SIX" <lsix@lancelotsix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.sqlalchemy: 1.2.3 -> 1.2.4
Date: Mon, 26 Feb 2018 09:38:01 +0000
Message-ID: <35660.patch.eb1bd3692805@nixpkgs.nixlore.dev>
In-Reply-To: <35660@nixpkgs.nixlore.dev>
References: <35660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35660/commits/eb1bd3692805a113f1691f6d46d4cbd6a4453194
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: http://docs.sqlalchemy.org/en/latest/changelog/changelog_12.html#change-1.2.4
---
 pkgs/development/python-modules/sqlalchemy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sqlalchemy/default.nix b/pkgs/development/python-modules/sqlalchemy/default.nix
index 18540cb63f8d..4f33b72933de 100644
--- a/pkgs/development/python-modules/sqlalchemy/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy/default.nix
@@ -11,11 +11,11 @@
 buildPythonPackage rec {
   pname = "SQLAlchemy";
   name = "${pname}-${version}";
-  version = "1.2.3";
+  version = "1.2.4";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "9e9ec143e2e246f385cfb2de8daa89d2fa466279addcb7be9e102988fdf33d24";
+    sha256 = "1lh9v10yrrz0prnqjf6hhgb5z23qicksq1dn2c76643byix515v9";
   };
 
   checkInputs = [
