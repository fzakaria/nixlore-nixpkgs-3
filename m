From: "Joshua Fern" <JoshuaFern@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] 0.75.0-rc1 > 0.75.0
Date: Wed, 22 Apr 2020 02:37:56 +0000
Message-ID: <85744.patch.008f978eca1f@nixpkgs.nixlore.dev>
In-Reply-To: <85744@nixpkgs.nixlore.dev>
References: <85744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85744/commits/008f978eca1f9474c9bbd60984439c86ca046617
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/dosbox-staging/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/emulators/dosbox-staging/default.nix b/pkgs/misc/emulators/dosbox-staging/default.nix
index 9bd70ceb0c8e..70447e65c743 100644
--- a/pkgs/misc/emulators/dosbox-staging/default.nix
+++ b/pkgs/misc/emulators/dosbox-staging/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "dosbox-staging";
-  version = "v0.75.0-rc1";
+  version = "v0.75.0";
 
   src = fetchFromGitHub {
     owner = "dreamer";
     repo = pname;
     rev = version;
-    sha256 = "0yr4ifpwk49cgy60y56hkpsyx89f8n45yqq5a9f8rvyq56m1nr1x";
+    sha256 = "00n5k2ya7ml55wvrk40p9il01f9k2q2b5g9b20n5zvbgv0d8c5ps";
   };
 
   hardeningDisable = [ "format" ];
