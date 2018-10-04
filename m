From: "Alex Leferry 2" <alexherbo2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] GRV: Fix typos in description
Date: Thu, 04 Oct 2018 21:53:52 +0000
Message-ID: <47888.patch.1bb4b16b3b15@nixpkgs.nixlore.dev>
In-Reply-To: <47888@nixpkgs.nixlore.dev>
References: <47888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47888/commits/1bb4b16b3b150ba67d0afd44c058a735b125de98
X-GitHub-Login: alexherbo2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/grv/default.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-and-tools/grv/default.nix b/pkgs/applications/version-management/git-and-tools/grv/default.nix
index 3b4e3a452111..962ddf98d6ce 100644
--- a/pkgs/applications/version-management/git-and-tools/grv/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/grv/default.nix
@@ -21,7 +21,7 @@ buildGo19Package {
   buildFlagsArray = [ "-ldflags=" "-X main.version=${version}" ];
 
   meta = with stdenv.lib; {
-    description = " GRV is a terminal interface for viewing git repositories";
+    description = "GRV is a terminal interface for viewing Git repositories";
     homepage = https://github.com/rgburke/grv;
     license = licenses.gpl3;
     platforms = platforms.unix;
