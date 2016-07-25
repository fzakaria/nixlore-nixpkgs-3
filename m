From: "Florian Fackler" <florian.fackler@mintao.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crashplan: Fixed the checksum
Date: Mon, 25 Jul 2016 13:25:56 +0000
Message-ID: <17249.patch.f1c1c1be6c58@nixpkgs.nixlore.dev>
In-Reply-To: <17249@nixpkgs.nixlore.dev>
References: <17249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17249/commits/f1c1c1be6c580a7c9d7a7cfe1ee5a8f4df2634ad
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/backup/crashplan/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/backup/crashplan/default.nix b/pkgs/applications/backup/crashplan/default.nix
index 0ba09c5a4f59..85e78686f22d 100644
--- a/pkgs/applications/backup/crashplan/default.nix
+++ b/pkgs/applications/backup/crashplan/default.nix
@@ -9,7 +9,7 @@ in stdenv.mkDerivation rec {
 
   crashPlanArchive = fetchurl {
     url = "https://download.code42.com/installs/linux/install/CrashPlan/CrashPlan_${version}_Linux.tgz";
-    sha256 = "1r50fyswvqjxsdslbyibbxwz2fs8iim15hxr0k05jrzmkhjm4g5v";
+    sha256 = "1vi6dqf8kc90axrgdcf6rwnhynxgxkc0qn6pbdp2gvkxdqxrprn8";
   };
 
   srcs = [ crashPlanArchive ];
