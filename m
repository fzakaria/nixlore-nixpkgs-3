From: "sjau" <github.com@sjau.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] easysnap: changing format to allow samba shadow_copy2 to work with snapshots
Date: Fri, 24 Apr 2020 13:33:44 +0000
Message-ID: <85939.patch.aa2ecc8488a7@nixpkgs.nixlore.dev>
In-Reply-To: <85939@nixpkgs.nixlore.dev>
References: <85939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85939/commits/aa2ecc8488a786ec0f44c0dbd5bcf6b7dfccd9cc
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/easysnap/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/backup/easysnap/default.nix b/pkgs/tools/backup/easysnap/default.nix
index 9b5450ba7a3b..1c7dc451a69a 100644
--- a/pkgs/tools/backup/easysnap/default.nix
+++ b/pkgs/tools/backup/easysnap/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation {
   pname = "easysnap";
-  version = "unstable-2020-04-04";
+  version = "unstable-2020-04-24";
 
   src = fetchFromGitHub {
     owner = "sjau";
     repo = "easysnap";
-    rev = "26f89c0c3cda01e2595ee19ae5fb8518da25b4ef";
-    sha256 = "sha256:1k49k1m7y8s099wyiiz8411i77j1156ncirynmjfyvdhmhcyp5rw";
+    rev = "95cfd1fdda5bc8c111eee171289d29b9f66081cd";
+    sha256 = "1hchqqj0k54f1174fvb6c6r19lrfq0ldfasm05qh6mbfjm6x390v";
   };
 
   installPhase = ''
