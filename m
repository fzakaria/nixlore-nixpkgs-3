From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zircolite: 4.10.2 -> 4.11.0
Date: Mon, 21 Dec 2026 07:03:16 +0000
Message-ID: <605364.patch.2198b0727ae4@nixpkgs.nixlore.dev>
In-Reply-To: <605364@nixpkgs.nixlore.dev>
References: <605364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605364/commits/2198b0727ae4b43f9254cd3b1b2aea7d0de02503
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zircolite/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zi/zircolite/package.nix b/pkgs/by-name/zi/zircolite/package.nix
index f599bf243afb..02f53d94c6eb 100644
--- a/pkgs/by-name/zi/zircolite/package.nix
+++ b/pkgs/by-name/zi/zircolite/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "zircolite";
-  version = "4.10.2";
+  version = "4.11.0";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "wagga40";
     repo = "Zircolite";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gJIWKXRx28v8/iZjfCLvEgRcGclQ5aQJ3njSljrauh8=";
+    hash = "sha256-ABjCQX0dVTdSDMArDIEhSbTu55Bn+bZBlAhVZyW9OxI=";
   };
 
   __darwinAllowLocalNetworking = true;
