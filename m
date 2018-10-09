From: "Nathan Yong" <nathyong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] helix-cli: remove program name from description
Date: Tue, 09 Oct 2018 03:10:33 +0000
Message-ID: <48091.patch.56faea6e2739@nixpkgs.nixlore.dev>
In-Reply-To: <48091@nixpkgs.nixlore.dev>
References: <48091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48091/commits/56faea6e27390354b5d6d650e1ab7780444f67f2
X-GitHub-Login: nathyong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to worldofpeace for the suggestions.
---
 pkgs/applications/version-management/helix-cli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/helix-cli/default.nix b/pkgs/applications/version-management/helix-cli/default.nix
index 60b8f30767c3..67801867a775 100644
--- a/pkgs/applications/version-management/helix-cli/default.nix
+++ b/pkgs/applications/version-management/helix-cli/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     [ stdenv.cc.libc ];
 
   meta = with stdenv.lib; {
-    description = "Helix Command-Line Client (p4)";
+    description = "Perforce Helix Command-Line Client";
     homepage = https://www.perforce.com;
     license = licenses.unfreeRedistributable;
     platforms = [ "x86_64-linux" ];
