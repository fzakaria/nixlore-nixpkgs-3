From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.serializable: 1.8.4 -> 1.8.9
Date: Thu, 17 Dec 2026 07:26:06 +0000
Message-ID: <603538.patch.4bcf9029387b@nixpkgs.nixlore.dev>
In-Reply-To: <603538@nixpkgs.nixlore.dev>
References: <603538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603538/commits/4bcf9029387b808f7b1141dc8b6fac493df76dc5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/serializable/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/serializable/default.nix b/pkgs/development/python-modules/serializable/default.nix
index 86d65f6e5f1e..df2dbb847e66 100644
--- a/pkgs/development/python-modules/serializable/default.nix
+++ b/pkgs/development/python-modules/serializable/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "serializable";
-  version = "1.8.4";
+  version = "1.8.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openvax";
     repo = "serializable";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OxnglzeHDXUJjp3UGH6h6YKwasrjKAFGt2HOgiadHTs=";
+    hash = "sha256-1tSMdfFxaqgE1roZSoxSXgkyKhXBAcJWEcgvG6wRDvs=";
   };
 
   build-system = [ setuptools ];
