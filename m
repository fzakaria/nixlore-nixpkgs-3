From: "deliciouslytyped" <47436522+deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] Update eclipse.nix
Date: Wed, 27 Mar 2019 17:58:41 +0000
Message-ID: <58453.patch.e4e52e320b25@nixpkgs.nixlore.dev>
In-Reply-To: <58453@nixpkgs.nixlore.dev>
References: <58453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58453/commits/e4e52e320b2572e2f82daa33d25f7ce250f51a10
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ghidra/eclipse.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/ghidra/eclipse.nix b/pkgs/tools/security/ghidra/eclipse.nix
index ee290b17b975..fdb1b8622f3e 100644
--- a/pkgs/tools/security/ghidra/eclipse.nix
+++ b/pkgs/tools/security/ghidra/eclipse.nix
@@ -3,7 +3,7 @@ ghidraDevZip: {eclipses, fetchzip}:
     name = "GhidraDev";
     version = "2.0.0";
 
-    sourceRoot = "."; #TODO I dont think this is correct but it works?
+    sourceRoot = ".";
 
     src = ghidraDevZip;
     }
