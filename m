From: "B" <32319131+btlvr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Fix capitalization
Date: Sat, 15 Feb 2020 20:39:50 +0000
Message-ID: <80201.patch.94e4fc12170a@nixpkgs.nixlore.dev>
In-Reply-To: <80201@nixpkgs.nixlore.dev>
References: <80201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80201/commits/94e4fc12170ab64416746659cc3fec5695ffb91e
X-GitHub-Login: btlvr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Jon <jonringer@users.noreply.github.com>
---
 pkgs/tools/security/dumpasn1/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/dumpasn1/default.nix b/pkgs/tools/security/dumpasn1/default.nix
index c3d1378c80ca..a1baa0e2ee54 100644
--- a/pkgs/tools/security/dumpasn1/default.nix
+++ b/pkgs/tools/security/dumpasn1/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description =
-      "object dump program that will dump data encoded using any of the ASN.1 encoding rules in a variety of user-specified formats";
+      "Object dump program that will dump data encoded using any of the ASN.1 encoding rules in a variety of user-specified formats";
     homepage = "https://www.cs.auckland.ac.nz/~pgut001/";
     maintainers = with maintainers; [ btlvr ];
     license = licenses.bsdOriginal;
