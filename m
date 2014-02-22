From: "Matej Cotman" <cotman.matej@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] remove a dot; add matejc as maintainer
Date: Sat, 22 Feb 2014 16:17:16 +0000
Message-ID: <1808.patch.4b48912d4b0d@nixpkgs.nixlore.dev>
In-Reply-To: <1808@nixpkgs.nixlore.dev>
References: <1808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1808/commits/4b48912d4b0d47a4bd0b3b9503d24f7aa0fe98f2
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/twmn/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/twmn/default.nix b/pkgs/applications/misc/twmn/default.nix
index 1c0a44da7eb6..65c2ccb5ff0b 100644
--- a/pkgs/applications/misc/twmn/default.nix
+++ b/pkgs/applications/misc/twmn/default.nix
@@ -21,8 +21,9 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
-    description = "A notification system for tiling window managers.";
+    description = "A notification system for tiling window managers";
     homepage = "https://github.com/sboli/twmn";
     platforms = with stdenv.lib.platforms; linux;
+    maintainers = [ stdenv.lib.maintainers.matejc ];
   };
 }
