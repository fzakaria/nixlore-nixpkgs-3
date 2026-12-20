From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudatext: 1.241.1.0 -> 1.242.1.5
Date: Sun, 20 Dec 2026 23:27:33 +0000
Message-ID: <605260.patch.6ccf3ba89691@nixpkgs.nixlore.dev>
In-Reply-To: <605260@nixpkgs.nixlore.dev>
References: <605260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605260/commits/6ccf3ba896911ff3ffde89d0bd69a89304768524
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cudatext/deps.json   | 24 ++++++++++++------------
 pkgs/by-name/cu/cudatext/package.nix |  4 ++--
 2 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/cu/cudatext/deps.json b/pkgs/by-name/cu/cudatext/deps.json
index 6d76122d9dbd..454e53bef8be 100644
--- a/pkgs/by-name/cu/cudatext/deps.json
+++ b/pkgs/by-name/cu/cudatext/deps.json
@@ -11,28 +11,28 @@
   },
   "ATFlatControls": {
     "owner": "Alexey-T",
-    "rev": "2026.11.23",
-    "hash": "sha256-iI7WqOZ72CBQH/jyS3w3aQYbWrNpiz3qJf92py5LHN0="
+    "rev": "2026.12.03",
+    "hash": "sha256-RSB/GAx81tJpJFPseQ0l1Hz0bN1e0NX6WHW6HWEKdlU="
   },
   "ATSynEdit": {
     "owner": "Alexey-T",
-    "rev": "2026.12.02",
-    "hash": "sha256-Mn1woqKLl0dSTGE92SZMQLrcpsYm4RMQXxZNjTFHgrU="
+    "rev": "2026.12.16.1",
+    "hash": "sha256-Vo+usmxnrItDhlZRH5ylD07VGC5wPyuXURYN7Lt3dhs="
   },
   "ATSynEdit_Cmp": {
     "owner": "Alexey-T",
-    "rev": "2026.11.17",
-    "hash": "sha256-tkpGRL+/YcOMZKoCdXcSy92VEnWN1Z766EY6RWHmF4w="
+    "rev": "2026.12.12",
+    "hash": "sha256-Bw6p3m2KbwZha6qLwIuInhL76boHml9aGIqDewsoO24="
   },
   "EControl": {
     "owner": "Alexey-T",
-    "rev": "2026.12.01",
-    "hash": "sha256-YDN2EhWthyyoh8+rTtp2pcj4fXiSyE1JDLT/PAei8r8="
+    "rev": "2026.12.15.2",
+    "hash": "sha256-T/3aJihuJfXZb6momlj5VDuGMJ7fg1d17H64auibQ28="
   },
   "ATSynEdit_Ex": {
     "owner": "Alexey-T",
-    "rev": "2026.11.30",
-    "hash": "sha256-uy+yE5WM8ttAzo/u3NrOATPSJxwH5QwDib06RYeoeRE="
+    "rev": "2026.12.16.1",
+    "hash": "sha256-wTTTarVqgG8m1reiOWioLe1UZJDf7OZGX7AW+W7bp7I="
   },
   "Python-for-Lazarus": {
     "owner": "Alexey-T",
@@ -51,7 +51,7 @@
   },
   "bgrabitmap": {
     "owner": "bgrabitmap",
-    "rev": "v11.7.1",
-    "hash": "sha256-q6a5lCWQ72vZeV5UOcpiH1x6lJVkA+Y54+u+g+jMukw="
+    "rev": "v11.8",
+    "hash": "sha256-scG2m/pBe2ojOf/HrFkes/VqbTEian7cnLn6vrIWgBA="
   }
 }
diff --git a/pkgs/by-name/cu/cudatext/package.nix b/pkgs/by-name/cu/cudatext/package.nix
index e87c977aa0e1..9f19ec36cabe 100644
--- a/pkgs/by-name/cu/cudatext/package.nix
+++ b/pkgs/by-name/cu/cudatext/package.nix
@@ -43,13 +43,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "cudatext";
-  version = "1.241.1.0";
+  version = "1.242.1.5";
 
   src = fetchFromGitHub {
     owner = "Alexey-T";
     repo = "CudaText";
     tag = finalAttrs.version;
-    hash = "sha256-ekoPaLqQXZaWVO81ygvpx3SscFUCCzTyuaxWBAm0uLo=";
+    hash = "sha256-kkCC3iT7rxzomsNi50yX49LtcTJ1sFi9EbonfiQtVd0=";
   };
 
   patches = [
