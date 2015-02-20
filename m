From: "Fedor Pakhomov" <pakhfn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Changes in meta for ddccontrol
Date: Fri, 20 Feb 2015 14:07:26 +0000
Message-ID: <6472.patch.0baa4eba330a@nixpkgs.nixlore.dev>
In-Reply-To: <6472@nixpkgs.nixlore.dev>
References: <6472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6472/commits/0baa4eba330a12172eab602d3d20c2ffc367d693
X-GitHub-Login: pakhfn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ddccontrol/ddccontrol-db.nix | 2 ++
 pkgs/tools/misc/ddccontrol/default.nix       | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/tools/misc/ddccontrol/ddccontrol-db.nix b/pkgs/tools/misc/ddccontrol/ddccontrol-db.nix
index 66a9a5024c01..199ed5b7eb00 100644
--- a/pkgs/tools/misc/ddccontrol/ddccontrol-db.nix
+++ b/pkgs/tools/misc/ddccontrol/ddccontrol-db.nix
@@ -29,7 +29,9 @@ stdenv.mkDerivation {
 
   meta = with stdenv.lib; {
     description = "Monitor database for DDCcontrol";
+    homepage = "http://http://ddccontrol.sourceforge.net/";
     license = licenses.gpl2;
     platforms = platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.pakhfn ];
   };
 }
\ No newline at end of file
diff --git a/pkgs/tools/misc/ddccontrol/default.nix b/pkgs/tools/misc/ddccontrol/default.nix
index 80d925cf0f98..3da2a14f4c7d 100644
--- a/pkgs/tools/misc/ddccontrol/default.nix
+++ b/pkgs/tools/misc/ddccontrol/default.nix
@@ -50,8 +50,10 @@ stdenv.mkDerivation {
    
   meta = with stdenv.lib; {
     description = "A program used to control monitor parameters by software";
+    homepage = "http://http://ddccontrol.sourceforge.net/";
     license = licenses.gpl2;
     platforms = platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.pakhfn ];
   };
 }
 	 
\ No newline at end of file
