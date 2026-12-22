From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlabform: 6.3.5 -> 6.4.0
Date: Tue, 22 Dec 2026 08:50:41 +0000
Message-ID: <605923.patch.ae4d2342d8e6@nixpkgs.nixlore.dev>
In-Reply-To: <605923@nixpkgs.nixlore.dev>
References: <605923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605923/commits/ae4d2342d8e613863568d957f0a8d4f9fe6b9604
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitlabform/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gitlabform/package.nix b/pkgs/by-name/gi/gitlabform/package.nix
index 6b28e6c9e663..b0733a595858 100644
--- a/pkgs/by-name/gi/gitlabform/package.nix
+++ b/pkgs/by-name/gi/gitlabform/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gitlabform";
-  version = "6.3.5";
+  version = "6.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gitlabform";
     repo = "gitlabform";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kgCzpL1OvDMKyfYf/x3svpsL4ZjSs6sB+uiI7oRp1CM=";
+    hash = "sha256-VOy2iDUOAzmiHMrMRDQGcgbBeBx4VdoCey8JgmhvIaE=";
   };
 
   postPatch = ''
