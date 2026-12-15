From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qpageview: 1.0.5 -> 1.0.6
Date: Tue, 15 Dec 2026 20:59:11 +0000
Message-ID: <602952.patch.5f2bc4348d0a@nixpkgs.nixlore.dev>
In-Reply-To: <602952@nixpkgs.nixlore.dev>
References: <602952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602952/commits/5f2bc4348d0a57cc007013287a6d9da6bde6f2fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qpageview/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qpageview/default.nix b/pkgs/development/python-modules/qpageview/default.nix
index 715701dbbde3..27cb5693901a 100644
--- a/pkgs/development/python-modules/qpageview/default.nix
+++ b/pkgs/development/python-modules/qpageview/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "qpageview";
-  version = "1.0.5";
+  version = "1.0.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "frescobaldi";
     repo = "qpageview";
     tag = "v${version}";
-    hash = "sha256-oXZr35ZD+cFEgRNojpiW14xceGC9taMNTFvXHmyyeFg=";
+    hash = "sha256-kAFDbBq5oxSoWxh/fYNlbvdHex3Byj0AJNugLF/6PkQ=";
   };
 
   build-system = [ hatchling ];
