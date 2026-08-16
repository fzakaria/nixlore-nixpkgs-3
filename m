From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.atlassian-python-api: 4.0.7 -> 5.0.10
Date: Sun, 16 Aug 2026 08:18:54 +0000
Message-ID: <553254.patch.0d080ea114af@nixpkgs.nixlore.dev>
In-Reply-To: <553254@nixpkgs.nixlore.dev>
References: <553254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553254/commits/0d080ea114af3f93b0b31273cd2f99159defedaa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/atlassian-python-api/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/atlassian-python-api/default.nix b/pkgs/development/python-modules/atlassian-python-api/default.nix
index b45eae544e2a..9ca637eaf3d4 100644
--- a/pkgs/development/python-modules/atlassian-python-api/default.nix
+++ b/pkgs/development/python-modules/atlassian-python-api/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "atlassian-python-api";
-  version = "4.0.7";
+  version = "5.0.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "atlassian-api";
     repo = "atlassian-python-api";
     tag = finalAttrs.version;
-    hash = "sha256-8zfM/3apGMo6sTPA5ESu2SkgVOJUA09Wz/pGR12fA7c=";
+    hash = "sha256-9nJMKQeswbA8hr53O+fddPK3xkubPL8pQ0WYhFyD+1o=";
   };
 
   build-system = [ setuptools ];
