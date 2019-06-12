From: "Daniel Vianna" <dmlvianna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/25] pytest-watch: init at 4.2.0--amend
Date: Wed, 12 Jun 2019 02:04:37 +0000
Message-ID: <63007.patch.53e81f6f7d8c@nixpkgs.nixlore.dev>
In-Reply-To: <63007@nixpkgs.nixlore.dev>
References: <63007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63007/commits/53e81f6f7d8c1da18d1b92c09b53775c9a4c9004
X-GitHub-Login: pasunboneleve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-watch/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytest-watch/default.nix b/pkgs/development/python-modules/pytest-watch/default.nix
index e494b1c5a8bd..83bbea618ae0 100644
--- a/pkgs/development/python-modules/pytest-watch/default.nix
+++ b/pkgs/development/python-modules/pytest-watch/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   
   meta = with lib; {
     homepage = "https://github.com/joeyespo/pytest-watch";
-    description = "Local continuous test runner with pytest and watchdog.";
+    description = "Local continuous test runner with pytest and watchdog";
     license = licenses.mit;
     maintainers = with maintainers; [ dmvianna ];
   };
