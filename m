From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crashplan: 4.7.0-r1 -> 4.7.0-r2
Date: Mon, 25 Jul 2016 23:51:24 +0000
Message-ID: <17262.patch.0a0172fffb00@nixpkgs.nixlore.dev>
In-Reply-To: <17262@nixpkgs.nixlore.dev>
References: <17262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17262/commits/0a0172fffb00cc20ed63bd508234e9be6ba9b99e
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

follow up to f1c1c1be: also increment the rev number
---
 pkgs/applications/backup/crashplan/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/backup/crashplan/default.nix b/pkgs/applications/backup/crashplan/default.nix
index 85e78686f22d..b6c658636bb2 100644
--- a/pkgs/applications/backup/crashplan/default.nix
+++ b/pkgs/applications/backup/crashplan/default.nix
@@ -2,7 +2,7 @@
 
 let
   version = "4.7.0";
-  rev = "1"; #tracks unversioned changes that occur on download.code42.com from time to time
+  rev = "2"; #tracks unversioned changes that occur on download.code42.com from time to time
 
 in stdenv.mkDerivation rec {
   name = "crashplan-${version}-r${rev}";
