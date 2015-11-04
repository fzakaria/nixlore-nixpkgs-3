From: =?utf-8?q?St=C3=A9phane_Jourdois?= <sjourdois@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python openpyxl: 2.2.4 -> 2.2.6
Date: Wed, 04 Nov 2015 21:15:27 +0000
Message-ID: <10830.patch.463b95c093bb@nixpkgs.nixlore.dev>
In-Reply-To: <10830@nixpkgs.nixlore.dev>
References: <10830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10830/commits/463b95c093bb6416bd065cc98d6e35c3f78ac91b
X-GitHub-Login: sjourdois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 48fd0fb246a9..6382f9290c6f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10438,13 +10438,13 @@ let
   };
 
   openpyxl = buildPythonPackage rec {
-    version = "2.2.4";
+    version = "2.2.6";
     name = "openpyxl-${version}";
 
     src = pkgs.fetchhg {
       url = "https://bitbucket.org/openpyxl/openpyxl";
       rev = "${version}";
-      sha256 = "1g9imbg4sjfyv5sqg2s7h4svhdmbnvq16hvc1a8jpaqq8nc2vjj2";
+      sha256 = "159cg3njsybjdmwr0458qc5k0m7hbq41h3fczxflc0wnh7ancrdf";
     };
 
     buildInputs = with self; [ pytest ];
