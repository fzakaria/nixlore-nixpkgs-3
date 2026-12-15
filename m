From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.midea-local: 15.5.0 -> 15.6.0
Date: Tue, 15 Dec 2026 09:10:28 +0000
Message-ID: <602701.patch.6603a462678c@nixpkgs.nixlore.dev>
In-Reply-To: <602701@nixpkgs.nixlore.dev>
References: <602701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602701/commits/6603a462678ce09cb76391f20f946b8f4095a813
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/midea-local/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/midea-local/default.nix b/pkgs/development/python-modules/midea-local/default.nix
index bf2d982eacf5..426f6a809da0 100644
--- a/pkgs/development/python-modules/midea-local/default.nix
+++ b/pkgs/development/python-modules/midea-local/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "midea-local";
-  version = "15.5.0";
+  version = "15.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "midea-lan";
     repo = "midea-local";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ywbCwvpSBd2+RoAYrgM1/9Aury5YgRRX+Wsgic9s+pI=";
+    hash = "sha256-2fQ3x02glaRJGfsKejqo40eYScs70rmUzZLLHEPPgfo=";
   };
 
   postPatch = ''
