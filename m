From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] q-text-as-data: 1.7.4 -> 2.0.0
Date: Fri, 29 Nov 2019 10:44:00 +0000
Message-ID: <74615.patch.78c9fe9a5352@nixpkgs.nixlore.dev>
In-Reply-To: <74615@nixpkgs.nixlore.dev>
References: <74615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74615/commits/78c9fe9a5352a16d3109427fb6c30b1e8146474e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/q-text-as-data/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/q-text-as-data/default.nix b/pkgs/tools/misc/q-text-as-data/default.nix
index e70b8274d364..c87601900603 100644
--- a/pkgs/tools/misc/q-text-as-data/default.nix
+++ b/pkgs/tools/misc/q-text-as-data/default.nix
@@ -2,13 +2,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "q-text-as-data";
-  version = "1.7.4";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "harelba";
     repo = "q";
     rev = version;
-    sha256 = "0p8rbfwwcqjyrix51v52zp9b03z4xg1fv2raf2ygqp9a4l27dca8";
+    sha256 = "154awl923aks6wbaqhx1znjrwfjgfc8nn7m4a248m8vrv16bh6nx";
   };
 
   buildInputs = [ python2 ];
