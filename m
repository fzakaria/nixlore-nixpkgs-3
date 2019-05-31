From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] simp_le: 0.9.0 -> 0.14.0
Date: Fri, 31 May 2019 04:00:17 +0000
Message-ID: <62283.patch.2f5b682c775f@nixpkgs.nixlore.dev>
In-Reply-To: <62283@nixpkgs.nixlore.dev>
References: <62283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62283/commits/2f5b682c775fd747f9b7d9236ea652aadcd0af93
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/zenhack/simp_le#0140

(intermediate versions are listed below)
---
 pkgs/tools/admin/simp_le/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/simp_le/default.nix b/pkgs/tools/admin/simp_le/default.nix
index f5be7719d0d2..329ce8bc05ba 100644
--- a/pkgs/tools/admin/simp_le/default.nix
+++ b/pkgs/tools/admin/simp_le/default.nix
@@ -2,11 +2,11 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "simp_le-client";
-  version = "0.9.0";
+  version = "0.14.0";
 
   src = python3Packages.fetchPypi {
     inherit pname version;
-    sha256 = "1yxfznd78zkg2f657v520zj5w4dvq5n594d0kpm4lra8xnpg4zcv";
+    sha256 = "0kqdgbdb835b74l8y79n2nvwgvbz07ij5k7f3q3hj7w4y49ribr3";
   };
 
   postPatch = ''
