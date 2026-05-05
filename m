From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] above: 2.8.1 -> 2.9
Date: Tue, 05 May 2026 16:48:33 +0000
Message-ID: <516942.patch.0e261b2cf348@nixpkgs.nixlore.dev>
In-Reply-To: <516942@nixpkgs.nixlore.dev>
References: <516942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516942/commits/0e261b2cf34808c1f1c8ec29a399d673ff230034
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ab/above/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ab/above/package.nix b/pkgs/by-name/ab/above/package.nix
index 1a5d95995d58..6308996f887a 100644
--- a/pkgs/by-name/ab/above/package.nix
+++ b/pkgs/by-name/ab/above/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "above";
-  version = "2.8.1";
+  version = "2.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "caster0x00";
     repo = "Above";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wyXWGfthzJeHZoJe4OKe9k2BIwLae/aOUtiJpT4SfHw=";
+    hash = "sha256-aM4IwMWUhci3bQnX1W4rf/rFpokYUJLBGvMKDPSHXNI=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
