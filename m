From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firebase-tools: 15.39.0 -> 16.0.1
Date: Tue, 22 Dec 2026 03:59:59 +0000
Message-ID: <605844.patch.d8482d92ef67@nixpkgs.nixlore.dev>
In-Reply-To: <605844@nixpkgs.nixlore.dev>
References: <605844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605844/commits/d8482d92ef6736414478048c0f822c85df6dadb8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firebase-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fi/firebase-tools/package.nix b/pkgs/by-name/fi/firebase-tools/package.nix
index 5cbaafbb4933..e06e3d499e5c 100644
--- a/pkgs/by-name/fi/firebase-tools/package.nix
+++ b/pkgs/by-name/fi/firebase-tools/package.nix
@@ -10,18 +10,18 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "firebase-tools";
-  version = "15.39.0";
+  version = "16.0.1";
 
   src = fetchFromGitHub {
     owner = "firebase";
     repo = "firebase-tools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bk6dlDR3ggl6OZO1qfUU4RtX+DJzLegNV3mHiCB4Fz4=";
+    hash = "sha256-CZ3REqhr/IREcgEqOrHJIp33sFL3bbsX3638y67ehpo=";
   };
 
   npmDepsFetcherVersion = 2;
 
-  npmDepsHash = "sha256-mKoJyOTllsCKwcm/UzZ73HT9pLFGurGvoMy2x6veZ/0=";
+  npmDepsHash = "sha256-ywqpWSDgu6c5hgO+CQ5pILWCRbsa9bJapNj7VBK+5kk=";
 
   # No more package-lock.json in upstream src
   postPatch = ''
