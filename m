From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] wpscan: fix typo in description
Date: Fri, 23 Nov 2018 16:18:02 +0000
Message-ID: <50958.patch.cdb05858375f@nixpkgs.nixlore.dev>
In-Reply-To: <50958@nixpkgs.nixlore.dev>
References: <50958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50958/commits/cdb05858375ffbd21e5e26c79812c6b14c5871af
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: nyanloutre <paul@nyanlout.re>
---
 pkgs/tools/security/wpscan/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/wpscan/default.nix b/pkgs/tools/security/wpscan/default.nix
index 39b809d07e53..0942830878b4 100644
--- a/pkgs/tools/security/wpscan/default.nix
+++ b/pkgs/tools/security/wpscan/default.nix
@@ -6,7 +6,7 @@ bundlerApp {
   exes = [ "wpscan" ];
 
   meta = with lib; {
-    description = "black box WordPress vulnerability scanner";
+    description = "Black box WordPress vulnerability scanner";
     homepage    = https://wpscan.org/;
     license     = licenses.unfreeRedistributable;
     maintainers = [ maintainers.nyanloutre ];
