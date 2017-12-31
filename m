From: "Luke Adams" <luke.adams@belljar.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] sambaMaster: 4.8_2017-12-25 -> 4.8.0_2018-01-25
Date: Sun, 31 Dec 2017 23:16:18 +0000
Message-ID: <33256.patch.376de06d0a6a@nixpkgs.nixlore.dev>
In-Reply-To: <33256@nixpkgs.nixlore.dev>
References: <33256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33256/commits/376de06d0a6a51be222ec6af633a40fc80dfd217
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/samba/master.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/samba/master.nix b/pkgs/servers/samba/master.nix
index a9cf894eabc8..f1dd7fe7b146 100644
--- a/pkgs/servers/samba/master.nix
+++ b/pkgs/servers/samba/master.nix
@@ -5,13 +5,13 @@
 
   (samba4.overrideAttrs(oldAttrs: rec {
     name = "samba-master${version}";
-    version = "4.8_2017-12-25";
+    version = "4.8.0_2018-01-25";
 
     src = fetchFromGitHub {
       owner = "samba-team";
       repo = "samba";
-      rev = "8a42954775df6795efa9b5ba5676301d14b3efac";
-      sha256 = "19pdnvs23ny8cbfd119dqv8mc1qbay6c2ibsn0imc9cnl4wdzqdg";
+      rev = "849169a7b6ed0beb78bbddf25537521c1ed2f8e1";
+      sha256 = "1535w787cy1x5ia9arjrg6hhf926wi8wm9qj0k0jgydy3600zpbv";
     };
 
     # Remove unnecessary install flags, same as <4.8 patch
