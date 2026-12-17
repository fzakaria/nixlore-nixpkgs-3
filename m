From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] librelane: unpin rapidfuzz
Date: Thu, 17 Dec 2026 22:36:40 +0000
Message-ID: <603980.patch.bdf0fdd917f6@nixpkgs.nixlore.dev>
In-Reply-To: <603980@nixpkgs.nixlore.dev>
References: <603980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603980/commits/bdf0fdd917f6d5dcf124d26c5c7162f0e8dd975c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librelane/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/librelane/package.nix b/pkgs/by-name/li/librelane/package.nix
index 3838fafa0065..df26fce88650 100644
--- a/pkgs/by-name/li/librelane/package.nix
+++ b/pkgs/by-name/li/librelane/package.nix
@@ -63,6 +63,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = [
     "click"
+    "rapidfuzz"
     # librelane pins cloup<4; every name it imports from cloup still exists in
     # cloup 4.0.0.
     "cloup"
