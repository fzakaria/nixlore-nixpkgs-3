From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] airwindows: 0-unstable-2026-11-21 -> 0-unstable-2026-12-20
Date: Sat, 05 Dec 2026 04:57:22 +0000
Message-ID: <597801.patch.9d5e8235dc6c@nixpkgs.nixlore.dev>
In-Reply-To: <597801@nixpkgs.nixlore.dev>
References: <597801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597801/commits/9d5e8235dc6c08ce835eb518921a7cd954b88466
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/airwindows/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ai/airwindows/package.nix b/pkgs/by-name/ai/airwindows/package.nix
index 9ea639634953..057f10e0446a 100644
--- a/pkgs/by-name/ai/airwindows/package.nix
+++ b/pkgs/by-name/ai/airwindows/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation {
   pname = "airwindows";
-  version = "0-unstable-2026-11-21";
+  version = "0-unstable-2026-12-20";
 
   src = fetchFromGitHub {
     owner = "airwindows";
     repo = "airwindows";
-    rev = "9ee15bc3f2d6461bdf2d7830c4544c71f300c341";
-    hash = "sha256-QSjXpVpJ1yiuVUuo92rgjYjQ4UMZicbkUdtNl9eohQk=";
+    rev = "2b01569fde968f0ff7cd6c8caa0cbb5bea7eff89";
+    hash = "sha256-y7b5gndWIkdksTqJcireQGKi7D9DgqlYSCd1tixW2ms=";
   };
 
   # we patch helpers because honestly im spooked out by where those variables
