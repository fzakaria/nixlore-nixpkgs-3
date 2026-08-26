From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.appthreat-vulnerability-db: 6.7.8 -> 7.0.11
Date: Wed, 26 Aug 2026 17:16:58 +0000
Message-ID: <556786.patch.09b1730298db@nixpkgs.nixlore.dev>
In-Reply-To: <556786@nixpkgs.nixlore.dev>
References: <556786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556786/commits/09b1730298db3572e7f49c8f245fe48be6fa74b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/appthreat-vulnerability-db/default.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
index f10145a767f4..52eee5c53121 100644
--- a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
+++ b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "appthreat-vulnerability-db";
-  version = "6.7.8";
+  version = "7.0.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AppThreat";
     repo = "vulnerability-db";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-w5TOQOU/b6qRkFlyo7AANYrj2Vnt7/Bwlkkm0xeeSuU=";
+    hash = "sha256-yAxnDqga1b1G6muyZ4DVzQNgTcca03Z7414XCzxX7Rc=";
   };
 
   pythonRelaxDeps = [
