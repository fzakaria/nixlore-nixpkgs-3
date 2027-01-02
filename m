From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.grandstream-home-api: 0.1.10 -> 0.1.14
Date: Sat, 02 Jan 2027 13:28:33 +0000
Message-ID: <610562.patch.687b3272f6b6@nixpkgs.nixlore.dev>
In-Reply-To: <610562@nixpkgs.nixlore.dev>
References: <610562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610562/commits/687b3272f6b647f20e635596b169667e1557ce31
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/grandstream-home-api/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/grandstream-home-api/default.nix b/pkgs/development/python-modules/grandstream-home-api/default.nix
index b49a77534517..a58817fce809 100644
--- a/pkgs/development/python-modules/grandstream-home-api/default.nix
+++ b/pkgs/development/python-modules/grandstream-home-api/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "grandstream-home-api";
-  version = "0.1.10";
+  version = "0.1.14";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wtxu-gs";
     repo = "grandstream_home_api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-owPg1YeebDwYtWorXm6HTUdO6FLsr/ea9o1uIKYT5mw=";
+    hash = "sha256-6bBxMvbV6B4zP5liQAB8v1hSO/2RX1ypt5X58VcVhRA=";
   };
 
   build-system = [ hatchling ];
